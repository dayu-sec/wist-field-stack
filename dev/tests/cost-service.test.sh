#!/usr/bin/env bash
# 成本入账服务（`wist-cost`）在栈里的接法回归。
#
#   ./dev/tests/cost-service.test.sh
#
# 钉住五件一改就出事的事：
#   1. **单实例**：spool 有独占文件锁，多实例会各拿一半分片、互删目录，还不会报错
#      —— 只会一直凑不齐到过期；
#   2. **先 migrate 再 serve**：没建表就起服务，`/internal/cost` 每片都 5xx；
#   3. **spool 是宿主目录不是命名卷**：镜像里没有 `/var/lib/wist-cost`，命名卷首次挂载
#      归 root，容器以 10001 跑就写不进去（`serve` 启动即失败）；
#   4. **成本库是站点级一个**，不跟客户 PG 走（客户库每客户一对，生命周期不同）；
#   5. **口令由 localize 生成、走密钥文件**：`vars.yml` / `.env` 里没有口令默认值
#      （默认值等于没有），`cost-pg` 也不映射宿主端口。
set -uo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
STACK="$(cd "${HERE}/../.." && pwd)"
COMPOSE="${STACK}/sys/docker-compose.yml"
VARS="${STACK}/sys/setting/vars.yml"
EXAMPLE="${STACK}/.env.example"
GEN="${STACK}/sys/scripts/add-customer.sh"

pass=0
fail=0
ok() { pass=$((pass + 1)); printf '  ok   %s\n' "$*"; }
no() { fail=$((fail + 1)); printf '  FAIL %s\n' "$*" >&2; }

# has <描述> <文件> <固定字符串>
has() {
  if grep -qF -- "$3" "$2"; then ok "$1"; else no "$1（${2##*/} 里找不到：$3）"; fi
}
# hasnt <描述> <文件> <固定字符串>
hasnt() {
  if grep -qF -- "$3" "$2"; then no "$1（${2##*/} 里不该出现：$3）"; else ok "$1"; fi
}

echo "① 服务与顺序"
has "有 cost 服务" "${COMPOSE}" "
  cost:"
has "有 cost-pg（站点级成本库）" "${COMPOSE}" "
  cost-pg:"
has "有一次性 migrate" "${COMPOSE}" "
  cost-migrate:"
has "migrate 跑 migrate 子命令" "${COMPOSE}" 'command: ["migrate"]'
has "cost 等 migrate 跑完才起" "${COMPOSE}" "condition: service_completed_successfully"
has "migrate 等 PG 健康" "${COMPOSE}" "condition: service_healthy"

echo "② 写入口与上限"
has "宿主端口来自 COST_BIND_IP/COST_HOST_PORT" "${COMPOSE}" '- "${COST_BIND_IP}:${COST_HOST_PORT}:8080"'
has "serve 监听容器内 8080" "${COMPOSE}" "0.0.0.0:8080"
has "连接串口令来自密钥文件" "${COMPOSE}" 'WIST_COST_DATABASE_URL: postgres://${COST_PG_USER}:${SEC_COST_PG_PASSWORD}@cost-pg:5432/${COST_PG_DB}'
has "PG 口令来自密钥文件" "${COMPOSE}" 'POSTGRES_PASSWORD: ${SEC_COST_PG_PASSWORD}'
hasnt '口令不是普通变量（没有 ${COST_PG_PASSWORD}）' "${COMPOSE}" '${COST_PG_PASSWORD}'
hasnt "连接串里不出现明文口令" "${COMPOSE}" "cost-dev-only"
if awk '/^  cost-pg:/{f=1;next} f&&/^  [a-z][a-z0-9_-]*:/{exit} f' "${COMPOSE}" | grep -q '^[[:space:]]*ports:'; then
  no "cost-pg 不能映射宿主端口（成本库只在 compose 网络内）"
else
  ok "cost-pg 不映射宿主端口"
fi

echo "③ spool：宿主目录 + 单实例"
has "spool 是宿主目录（init-stack 预建）" "${COMPOSE}" '${COST_SPOOL_DIR:-./data/cost-spool}:/var/lib/wist-cost/spool'
if grep -qE '^[[:space:]]+cost-spool:/var/lib' "${COMPOSE}"; then
  no "spool 不能用命名卷（首个挂载归 root，容器写不进）"
else
  ok "spool 没有用命名卷"
fi
if grep -qE 'replicas|^[[:space:]]+scale:' "${COMPOSE}"; then
  no "cost 不能配多实例（spool 独占锁，多实例会脑裂）"
else
  ok "没有 replicas / scale（单实例）"
fi
has "健康检查用二进制（镜像里没有 shell）" "${COMPOSE}" 'test: ["CMD", "/usr/local/bin/wist-cost", "healthz"]'

echo "④ 变量三处一致（值交给 env-example-drift 逐键比）"
for key in COST_REGISTRY COST_IMAGE_TAG COST_BIND_IP COST_HOST_PORT \
  COST_PG_DB COST_PG_USER COST_SPOOL_DIR; do
  has "vars.yml 有 ${key}" "${VARS}" "- name: ${key}"
  has ".env.example 有 ${key}" "${EXAMPLE}" "${key}="
done

echo "⑤ 成本库不按客户生成"
if grep -q 'cost' "${GEN}"; then
  no "add-customer.sh 不该碰成本（站点级一个库）：$(grep -n 'cost' "${GEN}" | head -3)"
else
  ok "add-customer.sh 不涉及 cost"
fi

echo "⑥ 口令由 localize 生成（不在 vars.yml / .env）"
PRJ="${STACK}/sys-prj.yml"
INIT="${STACK}/sys/scripts/init-stack.sh"
has "sys-prj 声明密钥文件" "${PRJ}" "file: .wist/sec-value.yml"
has "sys-prj 用 0640（非 root 容器能读）" "${PRJ}" 'mode: "0640"'
has "sys-prj 只注入成本库口令" "${PRJ}" "- SEC_COST_PG_PASSWORD"
has "init-stack 幂等生成口令" "${INIT}" "ensure_secret SEC_COST_PG_PASSWORD"
hasnt "vars.yml 不定义口令变量" "${VARS}" "- name: COST_PG_PASSWORD"
hasnt ".env.example 不含口令" "${EXAMPLE}" "COST_PG_PASSWORD="

echo
if [ "${fail}" -gt 0 ]; then
  echo "通过 ${pass}，失败 ${fail}" >&2
  exit 1
fi
echo "通过 ${pass}，失败 0"
