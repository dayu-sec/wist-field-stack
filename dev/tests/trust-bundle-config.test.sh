#!/usr/bin/env bash
# trust bundle / cred 增强的渲染值回归（`sys/scripts/init-field-config.sh`）。
#
#   ./dev/tests/trust-bundle-config.test.sh
#
# 为什么钉：trust bundle 路径 / 验签公钥路径 / service 白名单、以及 cred 入口证书指纹
# 都走渲染值（模板三花括号原样输出）。这里钉住默认值、显式空值关闭，以及多 service 的 TOML 字面量。
set -uo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=lib/sandbox.sh
. "${HERE}/lib/sandbox.sh"

# 计数器由 `lib/sandbox.sh` 里的 test_ok / test_no 维护（跨文件，shellcheck 看不见）
# shellcheck disable=SC2034
TEST_PASS=0
# shellcheck disable=SC2034
TEST_FAIL=0

read_json() { # $1=file $2=jq-like python expression path
  python3 - "$1" "$2" <<'PY'
import json
import sys

with open(sys.argv[1], encoding="utf-8") as handle:
    data = json.load(handle)
keys = sys.argv[2].split(".")
value = data
for key in keys:
    value = value[key]
if isinstance(value, (dict, list)):
    value = json.dumps(value, ensure_ascii=False)
print(value, end="")
PY
}

sandbox_init
sandbox_run add-customer.sh DEV-1 >/dev/null || test_no "add-customer.sh DEV-1 失败"
sandbox_run init-field-config.sh >/dev/null || test_no "init-field-config.sh 失败"

API_JSON="${SANDBOX}/configs/field-api/field-api.value.json"
CRED_JSON="${SANDBOX}/configs/field-api/cred.value.json"

[[ "$(read_json "${API_JSON}" field_api_trust_bundle_file)" == "/var/lib/wist/field-api/state/trust-bundle.json" ]] \
  && test_ok "trust bundle 默认落点" || test_no "trust bundle 默认落点不对"
[[ "$(read_json "${API_JSON}" field_api_trust_bundle_public_key_file)" == "/cred/trust-bundle-signing.pub" ]] \
  && test_ok "trust bundle 验签公钥默认路径" || test_no "trust bundle 验签公钥默认路径不对"
[[ "$(read_json "${API_JSON}" field_api_trust_services)" == '"wist-center"' ]] \
  && test_ok "trust services 默认 wist-center 字面量" || test_no "trust services 默认字面量不对"
[[ "$(read_json "${API_JSON}" field_api_trust_anchor_file)" == "/certs/public/web-ca.crt.pem" ]] \
  && test_ok "向 cred 暴露的信任证书默认 web CA" || test_no "信任证书默认路径不对"

[[ "$(read_json "${CRED_JSON}" field_api_cred_expected_cert_sha256)" == "" ]] \
  && test_ok "cred 入口证书指纹默认留空" || test_no "cred 入口证书指纹默认值不对"

# 显式空值 = 关闭 trust bundle（不能被脚本默认值顶回来）。
sed -i.bak 's|^FIELD_API_TRUST_BUNDLE_FILE=.*|FIELD_API_TRUST_BUNDLE_FILE=|' "${SANDBOX}/.env"
rm -f "${SANDBOX}/.env.bak"
sandbox_run init-field-config.sh >/dev/null || test_no "显式空值渲染失败"
[[ "$(read_json "${API_JSON}" field_api_trust_bundle_file)" == "" ]] \
  && test_ok "显式空值可关闭 trust bundle" || test_no "显式空值被默认值覆盖"

# 多 service：渲染成 TOML 数组字面量 `"a", "b"`（value.json 里再按 JSON 规则转义）。
sed -i.bak 's|^FIELD_API_TRUST_SERVICES=.*|FIELD_API_TRUST_SERVICES=wist-center, edge|' "${SANDBOX}/.env"
rm -f "${SANDBOX}/.env.bak"
sandbox_run init-field-config.sh >/dev/null || test_no "多 service 渲染失败"
[[ "$(read_json "${API_JSON}" field_api_trust_services)" == '"wist-center", "edge"' ]] \
  && test_ok "多 service 渲染为字面量数组" || test_no "多 service 渲染不对"

# 显式空值 = 不向 cred 暴露信任证书。
sed -i.bak 's|^FIELD_API_TRUST_ANCHOR_FILE=.*|FIELD_API_TRUST_ANCHOR_FILE=|' "${SANDBOX}/.env"
rm -f "${SANDBOX}/.env.bak"
sandbox_run init-field-config.sh >/dev/null || test_no "显式空值关闭信任证书渲染失败"
[[ "$(read_json "${API_JSON}" field_api_trust_anchor_file)" == "" ]] \
  && test_ok "显式空值可关闭信任证书暴露" || test_no "显式空值被默认路径覆盖"

# 固定入口指纹：原样进入渲染值。
sed -i.bak "s|^FIELD_API_CRED_EXPECTED_CERT_SHA256=.*|FIELD_API_CRED_EXPECTED_CERT_SHA256=aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa|" "${SANDBOX}/.env"
rm -f "${SANDBOX}/.env.bak"
sandbox_run init-field-config.sh >/dev/null || test_no "入口指纹渲染失败"
[[ "$(read_json "${CRED_JSON}" field_api_cred_expected_cert_sha256)" == "aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa" ]] \
  && test_ok "入口证书指纹进入渲染值" || test_no "入口证书指纹渲染不对"

test_summary
