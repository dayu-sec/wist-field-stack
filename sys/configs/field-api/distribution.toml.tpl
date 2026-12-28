# field-api 数据分发配置**模板**（handlebars，独立于 field-api.toml）。
# src : `sys/configs/field-api/distribution.toml.tpl`
# dst : `configs/field-api/distribution.toml`（field-api 默认读取主配置同目录的 distribution.toml）
# 值  : `configs/field-api/field-api.value.json`（与 field-api.toml 共用渲染值）
#
# 不配 `DISTRIBUTION_SNAPSHOT_BASE_URL`（空）= 没有 targets = 不启用分发。
# 配了之后按主配置 `[evidence].allowed_tenants`（多客户）逐个客户导出并推送到：
#   PUT <snapshot_base_url>/api/v1/open/atlas/snapshots/<kind>?tenant=<cust_id>
# `token` 是中心 admin / api 角色 Bearer 令牌，真值放 `.wist/sec-value.yml`
# 的 `SEC_CENTER_API_TOKEN`（不渲染、不落盘）。

interval_secs = {{distribution_interval_secs}}
{{#if distribution_ca_file}}
# 中心私有 CA 的信任锚（PEM）；不配则只信任系统根。
ca_file = "{{distribution_ca_file}}"
{{/if}}
{{#if distribution_snapshot_base_url}}

[[targets]]
id = "{{distribution_target_id}}"
source = "{{distribution_source}}"
kind = "{{distribution_kind}}"
snapshot_base_url = "{{distribution_snapshot_base_url}}"
token = "${SEC_CENTER_API_TOKEN}"
{{/if}}
{{#if distribution_external_target_id}}
{{#if distribution_snapshot_base_url}}

# 客户外部地址快照（exposure-reachability-lighthouse.md §18.2）；与主目标共用中心基地址与令牌。
[[targets]]
id = "{{distribution_external_target_id}}"
source = "external-addresses"
kind = "external-addresses"
snapshot_base_url = "{{distribution_snapshot_base_url}}"
token = "${SEC_CENTER_API_TOKEN}"
{{/if}}
{{/if}}
