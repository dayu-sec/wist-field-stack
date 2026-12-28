#!/usr/bin/env bash
# 备料 configs/ 的**渲染值**（`gx.tpl` 的输入）—— 由 `gx run localize` 调用。
#
# 用法：
#   sys/scripts/init-field-config.sh
#
# 产出（全部幂等；内容不变就不碰 mtime，避免每次 localize 都触发容器重启）：
#   configs/field-api/field-api.value.json    BFF 配置模板的渲染值
#   configs/field-api/cred.value.json         cred 接入模板的渲染值
#   configs/evidence/wist-evidence.value.json 证据服务模板的渲染值
#   configs/atlas/cells.json                  atlas 的客户→库路由
#   configs/cells/compose.yml                 客户 PG 的编排片段（compose `include` 引它）
#
# 值从哪来：**栈根 `.env`**（`gops sys localize` 生成，含 `values/<系统>/sys_value.yml` 的现场覆盖），
# 显式环境变量优先（gops localize 会把合并后的值直接注入流程环境）。
#
# 这里**没有密钥**：模板里的 `${SEC_…}` 原样保留，由服务启动时从 `.wist/sec-value.yml` 展开。
# 密钥不该出现在渲染值 / 渲染产物里 —— 那两份都会被备份、被 `find`、被人看。
#
# 为什么必须是脚本而不是在 GXL 里 printf：
#   GXL 字符串字面量**不做转义还原**（`\"` 会原样留下反斜杠），而命令由 `/bin/sh -c` 执行、
#   Debian/Ubuntu 的 /bin/sh 是 **dash**（printf 不认 `\"`）→ 反斜杠写进文件 → 非法 JSON →
#   `gx.tpl` 报 `parse json data file`，localize 中断；macOS 上 sh 是 bash（printf 吃掉反斜杠）
#   所以看不出问题 —— 典型「本机好好的、上云就炸」。写成脚本文件就没有这一层。
set -euo pipefail

# `set -e` 的静默退出是排查黑洞：脚本半途死掉、stderr 空白。
# 任何未被 if/&& 接住的失败都把行号打到 stderr。
# 为什么用 $0 / $? 而不用中间变量：`$(basename "$0")` 是**命令替换**，
# 在同一个字符串里先展开它会把 `$?` 冲成 0（已实测），行号与退出码就都错了。
trap 'echo "$0 失败：第 ${LINENO} 行（退出码 $?）" >&2' ERR

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STACK_ROOT="$(cd "${SCRIPT_DIR}/../.." && pwd)"

# 现场值：栈根 `.env`（显式环境变量优先）
# shellcheck source=lib/env-defaults.sh
. "${SCRIPT_DIR}/lib/env-defaults.sh"
load_env_defaults "${STACK_ROOT}"

FIELD_API_DIR="${STACK_ROOT}/configs/field-api"
EVIDENCE_DIR="${STACK_ROOT}/configs/evidence"
ATLAS_DIR="${STACK_ROOT}/configs/atlas"

note() { echo "  $*"; }
die() {
  echo "错误：$*" >&2
  exit 1
}

# ── 取值 + 校验 ────────────────────────────────────────────────────────────
#
# 校验是**为了不写出「看着成了」的坏配置**：值来自环境变量，一个多打的分号就会让
# `docker compose up` 之后才在服务启动日志里炸（而那时 localize 早就报成功了）。
need() {
  local key="$1"
  local value="${!key:-}"
  [ -n "${value}" ] || die "${key} 为空：先跑 \`gops sys localize\`（它生成栈根 .env），或看 \`values/<系统>/sys_value.yml\`"
  printf '%s' "${value}"
}

# 主机名 / IP（允许 IPv6 的方括号写法）
host_like() {
  local key="$1" value="$2"
  case "${value}" in
    *[!A-Za-z0-9.:_-]*) die "${key} 含非法字符：'${value}'（只允许 [A-Za-z0-9.:_-]）" ;;
  esac
  printf '%s' "${value}"
}

port_like() {
  local key="$1" value="$2"
  case "${value}" in
    '' | *[!0-9]*) die "${key} 不是端口号：'${value}'" ;;
  esac
  case "${value}" in
    0*) die "${key} 不是合法端口：'${value}'" ;;
  esac
  printf '%s' "${value}"
}

positive_int() {
  local key="$1" value="$2"
  case "${value}" in
    '' | *[!0-9]*) die "${key} 必须是正整数：'${value}'" ;;
    0*) die "${key} 必须是正整数（不能以 0 开头）：'${value}'" ;;
  esac
  printf '%s' "${value}"
}

# 自由文本（URL / 容器内路径 / true|false / 标识符）：只挡会破坏 JSON 的字符
text_like() {
  local key="$1" value="$2"
  case "${value}" in
    *'"'* | *\\*) die "${key} 含引号或反斜杠，无法安全写进渲染值：'${value}'" ;;
    *$'\n'*) die "${key} 含换行" ;;
  esac
  printf '%s' "${value}"
}

EVIDENCE_READ_PORT="$(port_like EVIDENCE_READ_PORT "$(need EVIDENCE_READ_PORT)")"
FLOW_RETENTION_DAYS="$(positive_int FLOW_RETENTION_DAYS "$(need FLOW_RETENTION_DAYS)")"

# ── 客户清单：唯一真相，且必须至少有一个客户 ─────────────────────────────
# evidence 0.3.0 / atlas 0.5.0 起去掉了默认后端：没有 [[storage.cell]] 就**拒绝启动**。
# 这里提前失败，别等到 `gops run start` 才看到 “evidence is unhealthy”。
CELLS_JSON="${STACK_ROOT}/configs/cells/cells.json"
[ -f "${CELLS_JSON}" ] || die "缺少客户清单 ${CELLS_JSON}：evidence / atlas 至少需要一个客户 cell。先运行 bash sys/scripts/add-customer.sh <cust_id> 登记客户，再重跑 localize；已有拓扑库时加 --atlas-tenant-id <原 UUID>（从 atlas 库 select tenant_id 取）。"

CELL_COUNT="$(python3 - "${CELLS_JSON}" <<'PY'
import json
import sys

path = sys.argv[1]
try:
    with open(path, encoding="utf-8") as handle:
        cells = json.load(handle)
except (OSError, json.JSONDecodeError) as err:
    print("读取客户清单失败：%s: %s" % (path, err), file=sys.stderr)
    raise SystemExit(2)
if not isinstance(cells, list):
    print("客户清单顶层必须是数组：%s" % path, file=sys.stderr)
    raise SystemExit(2)
missing = [str(index) for index, cell in enumerate(cells) if not cell.get("cust_id")]
if missing:
    print("客户清单第 %s 项缺 cust_id：%s" % (",".join(missing), path), file=sys.stderr)
    raise SystemExit(2)
print(len(cells))
PY
)" || die "客户清单不可用：${CELLS_JSON}"
[ "${CELL_COUNT}" -gt 0 ] || die "客户清单为空（${CELLS_JSON}）：evidence / atlas 至少需要一个客户 cell。先运行 bash sys/scripts/add-customer.sh <cust_id> 登记客户，再重跑 localize；已有拓扑库时加 --atlas-tenant-id <原 UUID>（从 atlas 库 select tenant_id 取）。"

# 旧对象布局（0.5.0 之前）：<数据根>/<cust>/objects → 现在是 <数据根>/objects/<cust>/objects。
# 旧文件不会自动变位置；不迁移的话索引能查、正文读会 502。这里只提醒，不搬数据。
# 迁移成功后脚本会在旧目录写 `.migrated-to-new-layout`，下一轮不再重复提醒。
python3 - "${CELLS_JSON}" <<'PY'
import json
import os
import sys

with open(sys.argv[1], encoding="utf-8") as handle:
    cells = json.load(handle)
for cell in cells:
    cust = cell.get("cust_id")
    host = cell.get("host_dir")
    if not cust or not host:
        continue
    legacy = os.path.join(host, "objects")
    marker = os.path.join(legacy, ".migrated-to-new-layout")
    if not os.path.isdir(legacy) or os.path.exists(marker):
        continue
    count = sum(len(files) for _, _, files in os.walk(legacy))
    if count == 0:
        continue
    target = os.path.join(os.path.dirname(host), "objects", cust, "objects")
    print("", file=sys.stderr)
    print("⚠ 发现旧对象布局：%s（%d 个文件）" % (legacy, count), file=sys.stderr)
    print("  当前 evidence 从 %s 读正文；未迁移的旧证据会 502。" % target, file=sys.stderr)
    print("  迁移（幂等，只补不覆盖）：bash sys/scripts/migrate-legacy-objects.sh --apply", file=sys.stderr)
PY

# 多客户：BFF 的可选客户集合来自客户清单（与 evidence 的 cells 同源，避免两份名单分叉）。
EVIDENCE_ALLOWED_TENANTS="$(python3 - "${CELLS_JSON}" <<'PY'
import json
import sys

with open(sys.argv[1], encoding="utf-8") as handle:
    cells = json.load(handle)
print(json.dumps([cell["cust_id"] for cell in cells if cell.get("cust_id")], ensure_ascii=False))
PY
)"
# 模板里 `allowed_tenants = [{{{...}}}]` 要的是逗号分隔的带引号字面量；空清单 → `[]`。
EVIDENCE_ALLOWED_LITERAL=""
if [ "${EVIDENCE_ALLOWED_TENANTS}" != "[]" ]; then
  EVIDENCE_ALLOWED_LITERAL="$(python3 - "${EVIDENCE_ALLOWED_TENANTS}" <<'PY'
import json
import sys

print(", ".join(json.dumps(item, ensure_ascii=False) for item in json.loads(sys.argv[1])))
PY
)"
fi
# value.json 里这一项是**字符串**（模板用三花括号原样输出），所以要按 JSON 规则转义双引号。
EVIDENCE_ALLOWED_LITERAL_JSON="${EVIDENCE_ALLOWED_LITERAL//\"/\\\"}"
EVIDENCE_SINK_HOST_PORT="$(port_like EVIDENCE_SINK_HOST_PORT "$(need EVIDENCE_SINK_HOST_PORT)")"
EVIDENCE_SINK_PUBLIC_HOST="$(host_like EVIDENCE_SINK_PUBLIC_HOST "$(need EVIDENCE_SINK_PUBLIC_HOST)")"
ATLAS_INGEST_HOST_PORT="$(port_like ATLAS_INGEST_HOST_PORT "$(need ATLAS_INGEST_HOST_PORT)")"
ATLAS_INGEST_PUBLIC_HOST="$(host_like ATLAS_INGEST_PUBLIC_HOST "$(need ATLAS_INGEST_PUBLIC_HOST)")"
VM_HOST_PORT="$(port_like VM_HOST_PORT "$(need VM_HOST_PORT)")"
METRICS_SINK_PUBLIC_HOST="$(host_like METRICS_SINK_PUBLIC_HOST "$(need METRICS_SINK_PUBLIC_HOST)")"
CREDENTIALS_HOST_PORT="$(port_like CREDENTIALS_HOST_PORT "$(need CREDENTIALS_HOST_PORT)")"
FIELD_API_AUDIENCE="$(text_like FIELD_API_AUDIENCE "$(need FIELD_API_AUDIENCE)")"

# 下面三个**合法地可以为空**（空 = 另一个分支）：
#   FIELD_API_ADVERTISE_HOST 空 → field-api 启动期就拒（有意如此，不签空名字的证书）
#   FIELD_API_CRED_URL       空 → 初始化页上让操作者填
#   FIELD_API_CRED_CA_FILE   空 → 必须开 insecure_tls
FIELD_API_ADVERTISE_HOST="$(host_like FIELD_API_ADVERTISE_HOST "${FIELD_API_ADVERTISE_HOST:-}")"
FIELD_API_CRED_URL="$(text_like FIELD_API_CRED_URL "${FIELD_API_CRED_URL:-}")"
FIELD_API_CRED_CA_FILE="$(text_like FIELD_API_CRED_CA_FILE "${FIELD_API_CRED_CA_FILE:-}")"
FIELD_API_CRED_INSECURE_TLS="$(text_like FIELD_API_CRED_INSECURE_TLS "${FIELD_API_CRED_INSECURE_TLS:-false}")"
FIELD_API_CRED_EXPECTED_CERT_SHA256="$(text_like FIELD_API_CRED_EXPECTED_CERT_SHA256 "${FIELD_API_CRED_EXPECTED_CERT_SHA256:-}")"
FIELD_API_REQUIRE_CRED_SIGNATURE="$(text_like FIELD_API_REQUIRE_CRED_SIGNATURE "${FIELD_API_REQUIRE_CRED_SIGNATURE:-false}")"

# trust bundle 消费（cred → peer → field-api）：默认开箱即用；留空关闭。
# 注意用 `${VAR-default}` 而不是 `${VAR:-default}`：站点显式写空值表示关闭 / 不按 service 过滤。
FIELD_API_TRUST_BUNDLE_FILE="$(text_like FIELD_API_TRUST_BUNDLE_FILE "${FIELD_API_TRUST_BUNDLE_FILE-/var/lib/wist/field-api/state/trust-bundle.json}")"
FIELD_API_TRUST_BUNDLE_PUBLIC_KEY_FILE="$(text_like FIELD_API_TRUST_BUNDLE_PUBLIC_KEY_FILE "${FIELD_API_TRUST_BUNDLE_PUBLIC_KEY_FILE-/cred/trust-bundle-signing.pub}")"
FIELD_API_TRUST_SERVICES="$(text_like FIELD_API_TRUST_SERVICES "${FIELD_API_TRUST_SERVICES-wist-center}")"
FIELD_API_TRUST_SERVICES_LITERAL="$(python3 - "${FIELD_API_TRUST_SERVICES}" <<'PY'
import json
import sys
items = [item.strip() for item in sys.argv[1].split(",") if item.strip()]
print(", ".join(json.dumps(item) for item in items))
PY
)"
FIELD_API_TRUST_SERVICES_LITERAL_JSON="${FIELD_API_TRUST_SERVICES_LITERAL//\"/\\\"}"
# 向 cred 暴露的信任证书（cred 主动来拉取）：默认 web CA；显式空值关闭。
FIELD_API_TRUST_ANCHOR_FILE="$(text_like FIELD_API_TRUST_ANCHOR_FILE "${FIELD_API_TRUST_ANCHOR_FILE-/certs/public/web-ca.crt.pem}")"

# 数据分发（可选）：snapshot_base_url 为空 = 不启用；配了就往中心快照端点推。
DISTRIBUTION_INTERVAL_SECS="$(text_like DISTRIBUTION_INTERVAL_SECS "${DISTRIBUTION_INTERVAL_SECS:-300}")"
DISTRIBUTION_TARGET_ID="$(text_like DISTRIBUTION_TARGET_ID "${DISTRIBUTION_TARGET_ID:-center-secure-access}")"
DISTRIBUTION_SOURCE="$(text_like DISTRIBUTION_SOURCE "${DISTRIBUTION_SOURCE:-secure-access-units}")"
DISTRIBUTION_KIND="$(text_like DISTRIBUTION_KIND "${DISTRIBUTION_KIND:-secure-access-units}")"
DISTRIBUTION_SNAPSHOT_BASE_URL="$(text_like DISTRIBUTION_SNAPSHOT_BASE_URL "${DISTRIBUTION_SNAPSHOT_BASE_URL:-}")"
DISTRIBUTION_CA_FILE="$(text_like DISTRIBUTION_CA_FILE "${DISTRIBUTION_CA_FILE:-}")"
# 外部地址快照伴随目标（external-addresses）：与主目标共用中心基地址与令牌；
# 未配基地址或主目标本身就是 external-addresses 时留空（模板不渲染，避免重复）。
DISTRIBUTION_EXTERNAL_TARGET_ID="$(text_like DISTRIBUTION_EXTERNAL_TARGET_ID "${DISTRIBUTION_EXTERNAL_TARGET_ID:-center-external-addresses}")"
if [ -z "${DISTRIBUTION_SNAPSHOT_BASE_URL}" ] || [ "${DISTRIBUTION_KIND}" = "external-addresses" ]; then
  DISTRIBUTION_EXTERNAL_TARGET_ID=""
fi

# 渲染值只在内容变化时落盘（compose 片段也走它：YAML 同样幂等，不碰 mtime）
write_rendered() {
  local dst="$1"
  shift
  local tmp
  tmp="$(mktemp "${dst}.XXXXXX")"
  "$@" >"${tmp}"
  chmod 644 "${tmp}"
  if [ -f "${dst}" ] && cmp -s "${tmp}" "${dst}"; then
    rm -f "${tmp}"
    note "渲染值一致，跳过：${dst}"
  else
    mv -f "${tmp}" "${dst}"
    note "已写渲染值：${dst}"
  fi
}

mkdir -p "${FIELD_API_DIR}" "${EVIDENCE_DIR}" "${ATLAS_DIR}" "${STACK_ROOT}/configs/web"

# 老现场收尾：bind 源缺失时 docker 会把**文件级**挂载目标建成**同名目录**
# （`configs/field-api/cred.toml` 变成目录）—— 之后 `gx.tpl` 往目录里写就会失败，
# 容器则报 `read ...: Is a directory`。这一步从 `init-stack.sh` 的 `copy_missing` 接过来了
# （那里已经不拷 configs），必须坚在渲染**之前**。
prune_bogus_dirs() {
  local path
  for path in \
    "${FIELD_API_DIR}/field-api.toml" \
    "${FIELD_API_DIR}/cred.toml" \
    "${EVIDENCE_DIR}/wist-evidence.toml" \
    "${STACK_ROOT}/configs/web/nginx.conf"; do
    [ -d "${path}" ] || continue
    if rmdir "${path}" 2>/dev/null; then
      note "清掉误建的目录：${path}（应是挂载点文件）"
    else
      die "${path} 是目录且非空，但本应是文件：人工确认后删掉再跑"
    fi
  done
}
prune_bogus_dirs

# ① BFF：`[evidence]` / `[atlas]` / `[metrics]` / `[integration]`
write_rendered "${FIELD_API_DIR}/field-api.value.json" cat <<EOF
{
  "evidence_read_port": ${EVIDENCE_READ_PORT},
  "evidence_allowed_tenants": "${EVIDENCE_ALLOWED_LITERAL_JSON}",
  "evidence_sink_public_host": "${EVIDENCE_SINK_PUBLIC_HOST}",
  "evidence_sink_host_port": ${EVIDENCE_SINK_HOST_PORT},
  "atlas_ingest_public_host": "${ATLAS_INGEST_PUBLIC_HOST}",
  "atlas_ingest_host_port": ${ATLAS_INGEST_HOST_PORT},
  "metrics_sink_public_host": "${METRICS_SINK_PUBLIC_HOST}",
  "vm_host_port": ${VM_HOST_PORT},
  "distribution_interval_secs": ${DISTRIBUTION_INTERVAL_SECS},
  "distribution_target_id": "${DISTRIBUTION_TARGET_ID}",
  "distribution_source": "${DISTRIBUTION_SOURCE}",
  "distribution_kind": "${DISTRIBUTION_KIND}",
  "distribution_snapshot_base_url": "${DISTRIBUTION_SNAPSHOT_BASE_URL}",
  "distribution_ca_file": "${DISTRIBUTION_CA_FILE}",
  "distribution_external_target_id": "${DISTRIBUTION_EXTERNAL_TARGET_ID}",
  "field_api_trust_bundle_file": "${FIELD_API_TRUST_BUNDLE_FILE}",
  "field_api_trust_bundle_public_key_file": "${FIELD_API_TRUST_BUNDLE_PUBLIC_KEY_FILE}",
  "field_api_trust_services": "${FIELD_API_TRUST_SERVICES_LITERAL_JSON}",
  "field_api_trust_anchor_file": "${FIELD_API_TRUST_ANCHOR_FILE}"
}
EOF

# ② cred 接入：`[verify]` / `[init]` / `[publish]`
#
# `require_signature` / `insecure_tls` 用**字符串**（`"true"`）而不是 bool：
# cred-peer 的配置解析两种都认，但字符串能原样表达“这一版还没定”的空值。
write_rendered "${FIELD_API_DIR}/cred.value.json" cat <<EOF
{
  "field_api_audience": "${FIELD_API_AUDIENCE}",
  "field_api_require_cred_signature": "${FIELD_API_REQUIRE_CRED_SIGNATURE}",
  "field_api_insecure_tls": "${FIELD_API_CRED_INSECURE_TLS}",
  "field_api_cred_expected_cert_sha256": "${FIELD_API_CRED_EXPECTED_CERT_SHA256}",
  "field_api_cred_url": "${FIELD_API_CRED_URL}",
  "field_api_cred_ca_file": "${FIELD_API_CRED_CA_FILE}",
  "field_api_advertise_host": "${FIELD_API_ADVERTISE_HOST}",
  "credentials_host_port": ${CREDENTIALS_HOST_PORT}
}
EOF

# ③ 证据服务：读监听端口（与 BFF / compose 健康检查同一个来源）
#
# 多客户：把 `configs/cells/cells.json`（客户清单，由 `add-customer.sh` 维护）
# 转成渲染值 `evidence_cells`，模板里用 `{{#each}}` 展开成 `[[storage.cell]]`。
# 清单缺失 / 为空已在脚本开头直接失败（evidence 0.3.0 起没有默认后端）。
EVIDENCE_CELLS_JSON="$(python3 - "${CELLS_JSON}" <<'PY'
import json
import sys

with open(sys.argv[1], encoding="utf-8") as handle:
    cells = json.load(handle)
# 只保留渲染需要的三个字段（清单里还有给脚本自己用的 host_dir / pg_port）
keep = [
    {
        "cust_id": cell["cust_id"],
        "database_url": cell["database_url"],
        "objects_dir": cell["objects_dir"],
    }
    for cell in cells
]
print(json.dumps(keep, ensure_ascii=False))
PY
)"

write_rendered "${EVIDENCE_DIR}/wist-evidence.value.json" cat <<EOF
{
  "evidence_read_port": ${EVIDENCE_READ_PORT},
  "flow_retention_days": ${FLOW_RETENTION_DAYS},
  "evidence_cells": ${EVIDENCE_CELLS_JSON}
}
EOF

# ④ 资产拓扑（atlas）：同一个客户清单 → `configs/atlas/cells.json`。
#
# 与证据 cells **同源**（cells.json），不各维护一份。差异：
#   - atlas 的租户是**登记时固化的 UUID**（`atlas_tenant_id`），不在运行时派生；
#   - 清单**不含口令**：只给 host/user/database，口令由 compose 注入
#     `WIST_ATLAS_PG_PASSWORD`，所以这份可以 0644 跟着 configs/ 备份。
# 清单为空 = atlas 起不来（0.5.0 去掉了默认库，与 evidence 的 cells 同口径）。
ATLAS_CELLS_JSON="$(python3 - \
  "${CELLS_JSON}" "${ATLAS_PG_DB:-wist_atlas}" "${ATLAS_PG_USER:-atlas}" <<'PY'
import json
import sys

cells_path, database, user = sys.argv[1:4]
try:
    with open(cells_path, encoding="utf-8") as handle:
        cells = json.load(handle)
except (FileNotFoundError, json.JSONDecodeError):
    cells = []

out = []
for cell in cells:
    cust_id = cell.get("cust_id")
    tenant_id = cell.get("atlas_tenant_id")
    if not cust_id or not tenant_id:
        # 早期登记的客户没有拓扑库：跳过并提醒（重跑 add-customer.sh 补齐）。
        print(
            f"warning: 客户 {cust_id or '?'} 缺 atlas 登记，本轮不进 atlas 清单；"
            f"重跑 add-customer.sh {cust_id or '<cust>'} 补齐",
            file=sys.stderr,
        )
        continue
    out.append(
        {
            "cust_id": cust_id,
            "tenant_id": tenant_id,
            "host": f"pg-{cust_id}-atlas",
            "database": database,
            "user": user,
        }
    )

print(json.dumps({"default_tenant": None, "cells": out}, ensure_ascii=False))
PY
)"
write_rendered "${ATLAS_DIR}/cells.json" printf '%s\n' "${ATLAS_CELLS_JSON}"

# ⑤ 客户 PG 的 compose 片段：同一份清单 → `configs/cells/compose.yml`。
#
# 为什么归 localize：这份文件是**编排产物**，不是手写配置。以前由 `add-customer.sh`
# 顺手写，结果是「加了客户但没再跑脚本」的现场（手工恢复了一份清单）会留下两套不一致；
# 现在与 evidence/atlas 的客户路由同一个产生点、同一个时机（localize）。
# `add-customer.sh` 只改清单，不再碰这里。
#
# 文件**必须存在**：主 compose 用 `include` 引它，缺文件 `docker compose` 直接报错。
# 没有客户就是 `services: {}`（与 `sys/configs/cells/compose.yml` 种子一致）。
CELLS_DIR="${STACK_ROOT}/configs/cells"
CELLS_COMPOSE="${CELLS_DIR}/compose.yml"
mkdir -p "${CELLS_DIR}"
write_rendered "${CELLS_COMPOSE}" python3 - "${CELLS_JSON}" <<'PY'
import json
import sys

cells_path = sys.argv[1]
try:
    with open(cells_path, encoding="utf-8") as handle:
        cells = json.load(handle)
except (FileNotFoundError, json.JSONDecodeError):
    cells = []

header = """# 由 `sys/scripts/init-field-config.sh` 从 `configs/cells/cells.json` **全量生成**
# （`gops sys localize` 的一部分），不要手改：下一次 localize 会盖掉。
#
# 每个客户一个独立 postgres：独立数据目录 = 独立故障域/备份粒度。
# 不绑宿主端口（证据服务在 compose 网络上直连 `pg-<cust>:5432`）。
# 要开放给运维排查，用 `add-customer.sh <cust> --pg-port <port>` 重新登记。
"""

lines = [header]
if not cells:
    lines.append("services: {}\n")
else:
    lines.append("services:")
    for cell in cells:
        cust = cell["cust_id"]
        lines.append(f"  pg-{cust}:")
        lines.append(f"    container_name: ${{CELL_NAME:-wist-field-stack}}-pg-{cust}")
        lines.append(
            "    image: ${PG_REGISTRY:-docker.io/library}/postgres:${PG_IMAGE_TAG:-16}"
        )
        lines.append("    restart: unless-stopped")
        lines.append("    environment:")
        lines.append("      POSTGRES_DB: ${EVIDENCE_PG_DB:-wist_evidence}")
        lines.append("      POSTGRES_USER: ${EVIDENCE_PG_USER:-evidence}")
        lines.append("      POSTGRES_PASSWORD: ${EVIDENCE_PG_PASSWORD}")
        lines.append("      TZ: ${TZ:-Asia/Shanghai}")
        if cell.get("pg_port"):
            lines.append("    ports:")
            lines.append(f'      - "${{PG_BIND_IP:-127.0.0.1}}:{cell["pg_port"]}:5432"')
        lines.append("    volumes:")
        lines.append(f'      - {cell["host_dir"]}/pg:/var/lib/postgresql/data')
        lines.append("    healthcheck:")
        lines.append(
            '      test: ["CMD-SHELL", "pg_isready -U '
            '${EVIDENCE_PG_USER:-evidence} -d ${EVIDENCE_PG_DB:-wist_evidence}"]'
        )
        lines.append("      interval: 5s")
        lines.append("      timeout: 5s")
        lines.append("      retries: 20")
        lines.append("")

        # 拓扑库（atlas）：同一套形态，换成 atlas 的库名 / 用户 / 目录。
        # 早期登记的客户没有 atlas_* 字段 —— 跳过并提示重跑，别把半成品写进编排。
        atlas_tenant = cell.get("atlas_tenant_id")
        atlas_dir = cell.get("atlas_host_dir")
        if not (atlas_tenant and atlas_dir):
            print(
                f"warning: 客户 {cust} 缺 atlas 登记（atlas_tenant_id/atlas_host_dir），"
                f"本轮跳过拓扑库；重跑 add-customer.sh {cust} 补齐",
                file=sys.stderr,
            )
            continue
        lines.append(f"  pg-{cust}-atlas:")
        lines.append(
            f"    container_name: ${{CELL_NAME:-wist-field-stack}}-pg-{cust}-atlas"
        )
        lines.append(
            "    image: ${PG_REGISTRY:-docker.io/library}/postgres:${PG_IMAGE_TAG:-16}"
        )
        lines.append("    restart: unless-stopped")
        lines.append("    environment:")
        lines.append("      POSTGRES_DB: ${ATLAS_PG_DB:-wist_atlas}")
        lines.append("      POSTGRES_USER: ${ATLAS_PG_USER:-atlas}")
        lines.append("      POSTGRES_PASSWORD: ${ATLAS_PG_PASSWORD}")
        lines.append("      TZ: ${TZ:-Asia/Shanghai}")
        lines.append("    volumes:")
        # `atlas_host_dir` 已经是 `<数据根>/<cust>/pg-atlas`，不要再拼一层。
        lines.append(f"      - {atlas_dir}:/var/lib/postgresql/data")
        lines.append("    healthcheck:")
        lines.append(
            '      test: ["CMD-SHELL", "pg_isready -U '
            '${ATLAS_PG_USER:-atlas} -d ${ATLAS_PG_DB:-wist_atlas}"]'
        )
        lines.append("      interval: 5s")
        lines.append("      timeout: 5s")
        lines.append("      retries: 20")
        lines.append("")
    # 去重空行
    while lines and lines[-1] == "":
        lines.pop()
    lines.append("")

# 用 write 而不是 print：末尾的 `lines.append("")` 已经给了换行，
# print 会再多一个空行（与旧产物不再逐字节一致，会让一次 localize 白重写一遍）。
sys.stdout.write("\n".join(lines))
PY

