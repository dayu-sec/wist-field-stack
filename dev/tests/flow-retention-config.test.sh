#!/usr/bin/env bash
# 流记录分区保留配置（FLOW_RETENTION_DAYS）在栈里的渲染回归。
#
#   ./dev/tests/flow-retention-config.test.sh
#
# 钉住三件：
#   1. 栈默认把 FLOW_RETENTION_DAYS=30 渲染进 `wist-evidence.value.json`；
#   2. 现场覆盖（如 7）能透传到渲染值；
#   3. 0 在 localize 阶段就被拒，不会等到证据服务启动才报错。
set -uo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO="$(cd "${HERE}/../.." && pwd)"
# shellcheck source=lib/sandbox.sh
. "${HERE}/lib/sandbox.sh"

# 计数器由 `lib/sandbox.sh` 里的 test_ok / test_no 维护（跨文件，shellcheck 看不见）
# shellcheck disable=SC2034
TEST_PASS=0
# shellcheck disable=SC2034
TEST_FAIL=0

read_retention() {
  python3 - "$1" <<'PY'
import json
import sys

with open(sys.argv[1], encoding="utf-8") as handle:
    print(json.load(handle)["flow_retention_days"])
PY
}

sandbox_init
sandbox_run add-customer.sh DEV-R1 >/dev/null || {
  echo "add-customer.sh 失败" >&2
  exit 1
}
if sandbox_run init-field-config.sh >/dev/null; then
  test_ok "init-field-config.sh 默认渲染成功"
else
  test_no "init-field-config.sh 默认渲染失败"
fi

echo "① 默认值"
if [ "$(read_retention "${SANDBOX}/configs/evidence/wist-evidence.value.json")" = "30" ]; then
  test_ok "默认 flow_retention_days = 30"
else
  test_no "默认值不是 30：$(read_retention "${SANDBOX}/configs/evidence/wist-evidence.value.json")"
fi

echo "② 现场覆盖"
if (cd "${SANDBOX}" && FLOW_RETENTION_DAYS=7 bash sys/scripts/init-field-config.sh >/dev/null); then
  test_ok "FLOW_RETENTION_DAYS=7 渲染成功"
else
  test_no "FLOW_RETENTION_DAYS=7 渲染失败"
fi
if [ "$(read_retention "${SANDBOX}/configs/evidence/wist-evidence.value.json")" = "7" ]; then
  test_ok "覆盖值 7 进入渲染值"
else
  test_no "覆盖值没有进入渲染值：$(read_retention "${SANDBOX}/configs/evidence/wist-evidence.value.json")"
fi

echo "③ 非法值"
if (cd "${SANDBOX}" && FLOW_RETENTION_DAYS=0 bash sys/scripts/init-field-config.sh >"${SANDBOX}/zero.log" 2>&1); then
  test_no "FLOW_RETENTION_DAYS=0 应当失败"
else
  test_ok "FLOW_RETENTION_DAYS=0 在 localize 阶段被拒"
fi
if grep -q "FLOW_RETENTION_DAYS" "${SANDBOX}/zero.log"; then
  test_ok "错误信息点名 FLOW_RETENTION_DAYS"
else
  test_no "错误信息没有点名 FLOW_RETENTION_DAYS"
fi

echo "④ 模板"
if grep -qF "retention_days = {{flow_retention_days}}" \
  "${REPO}/sys/configs/evidence/wist-evidence.toml.tpl"; then
  test_ok "证据配置模板渲染 retention_days"
else
  test_no "证据配置模板没有渲染 retention_days"
fi

test_summary
