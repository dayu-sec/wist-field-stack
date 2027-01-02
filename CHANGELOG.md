# CHANGELOG

## [0.6.106-beta] - 2027-01-02

与 `0.6.106-alpha` 内容相同，推进到 beta 通道（代码与制品内容无变化）。

## [0.6.106-alpha] - 2027-01-02

### 跟版

- `FIELD_WEB_IMAGE_TAG` `v0.22.8-alpha` → **`v0.22.9-alpha`**：跟随
  `@dayu-sec/wist-atlas-graph 0.15.1`，暴露面结果中文文案统一「可达」→「可访问」。

## [0.6.105-alpha] - 2027-01-02

### 跟版

- `FIELD_WEB_IMAGE_TAG` `v0.22.7-alpha` → **`v0.22.8-alpha`**：跟随
  `@dayu-sec/wist-atlas-graph 0.15.0`，主机卡 / 详情展示内网 IP、公网 IP（及 IPv6），
  网络接口卡展示主机在该接口上的地址与 CIDR。

## [0.6.104-alpha] - 2027-01-01

### 跟版

- `ATLAS_IMAGE_TAG` `v0.30.0-alpha` → **`v0.31.0-alpha`**：发现快照新增已安装软件清单
  `payload.packages`（`name` / `product_id` / `category` / `version` 等，`os` 单独字段），
  供资产目录消费。

## [0.6.103-alpha] - 2026-12-31

### 跟版

- `FIELD_WEB_IMAGE_TAG` `v0.22.6-alpha` → **`v0.22.7-alpha`**：网络资产 / 软件资产 /
  流量拓扑页新增「复制数据 JSON」按钮（复制当前页面已加载数据，供 AI 分析）。

## [0.6.102-alpha] - 2026-12-30

### 跟版

- `FIELD_WEB_IMAGE_TAG` `v0.22.5-alpha` → **`v0.22.6-alpha`**：资产拓扑页新增
  「复制数据 JSON」按钮（复制当前主机完整数据，供 AI 分析）。

## [0.6.101-alpha] - 2026-12-30

### 跟版

- `ATLAS_IMAGE_TAG` `v0.29.0-alpha` → **`v0.30.0-alpha`**：暴露面数据对外只读接口
  （`GET /api/exposure/hosts` / `GET /api/hosts/{id}/exposure`），「接口可用性」页
  的资产拓扑接口清单同步出现这两条。

## [0.6.100-alpha] - 2026-12-30

### 跟版

- `FIELD_WEB_IMAGE_TAG` `v0.22.4-alpha` → **`v0.22.5-alpha`**：跟随 `wist-atlas-graph 0.14.0`——
  暴露面外部地址补齐 v4 证据（观测/覆盖、报告命题与证据、扫描清单、逐目标证据）。
- `ATLAS_IMAGE_TAG` `v0.28.0-alpha` → **`v0.29.0-alpha`**：接收并透出
  `wist.extfact.exposure/v4`（迁移 0038），旧 v3 事实仍可读。

## [0.6.99-alpha] - 2026-12-30

### 跟版

- `FIELD_WEB_IMAGE_TAG` `v0.22.3-alpha` → **`v0.22.4-alpha`**：跟随 `wist-atlas-graph 0.13.2`——
  暴露面外部地址段竖向分块，证据逐目标一行。

## [0.6.98-alpha] - 2026-12-30

### 跟版

- `FIELD_WEB_IMAGE_TAG` `v0.22.2-alpha` → **`v0.22.3-alpha`**：跟随 `wist-atlas-graph 0.13.1`——
  暴露面外部地址表列头改为判定/命题/证据、证据不再截断、入站观测文案与口径修正。

## [0.6.97-alpha] - 2026-12-30

### 跟版

- `FIELD_WEB_IMAGE_TAG` `v0.22.1-alpha` → **`v0.22.2-alpha`**：跟随 `wist-atlas-graph 0.13.0`——
  暴露面「外部地址」段补与调查报告同口径的「结论 / 证明、证伪、未决的命题与全部目标证据」。

## [0.6.96-alpha] - 2026-12-30

### 跟版

- `FIELD_WEB_IMAGE_TAG` `v0.22.0-alpha` → **`v0.22.1-alpha`**：跟随 `wist-atlas-graph 0.12.0`——
  资产拓扑搜索改为过滤（只保留命中节点与两端都命中的连线，换层时清空搜索）；
  暴露面新增客户外部地址可达性表，信息卡按实测高度布局。

## [0.6.95-alpha] - 2026-12-30

### 跟版

- `ATLAS_IMAGE_TAG` `v0.27.0-alpha` → **`v0.28.0-alpha`**：主机落库 `os_type`（`os.type`），
  软件/动态库接口增加 `platform` 与 `?platform=` 筛选（按主机平台过滤后再聚合）。
- `FIELD_WEB_IMAGE_TAG` `v0.21.5-alpha` → **`v0.22.0-alpha`**：软件页新增平台筛选
  （全部 / Linux / Windows / macOS），按软件与动态库表格增加平台列，机器列表带平台徽标。

## [0.6.94-alpha] - 2026-12-30

### 跟版

- `ATLAS_IMAGE_TAG` `v0.26.1-alpha` → **`v0.27.0-alpha`**：软件资产透传 `governed_software[].product_id`
  并落库 `claimed_product_id`，`software_key()` 改为产品 id 优先、包名兜底（跨平台/发行版同一软件
  聚为一条）；新增 `windows_service` 锚点与 `registry_uninstall` / `appx` 声称来源。

## [0.6.93-alpha] - 2026-12-29

### 跟版

- `ATLAS_IMAGE_TAG` `v0.26.0-alpha` → **`v0.26.1-alpha`**：V2 响应 `tenant_id` 统一为对外客户号
  （与 `?tenant=` 同 ID 空间），Atlas 内部租户 UUID 改由 `atlas_tenant_id` 输出。

## [0.6.92-alpha] - 2026-12-29

### 跟版

- `ATLAS_IMAGE_TAG` `v0.25.1-alpha` → **`v0.26.0-alpha`**：外部可达性扩展事实接收并输出
  归属证据字段（`inbound_match` / `marker_ttl` / `marker_tos` / `marker_hops` / `dscp_cleared` /
  `inbound_ambiguous`）。

## [0.6.91-alpha] - 2026-12-29

### 跟版

- `ATLAS_IMAGE_TAG` `v0.25.0-alpha` → **`v0.25.1-alpha`**：接受 `terminated_at_host=not_exposed`
  的外部可达性扩展事实入库。

## [0.6.90-alpha] - 2026-12-28

### 新增

- field-api 数据分发模板新增伴随目标 `external-addresses`：配置了 `DISTRIBUTION_SNAPSHOT_BASE_URL`
  时一并推送客户外部地址快照到中心（新变量 `DISTRIBUTION_EXTERNAL_TARGET_ID`，默认
  `center-external-addresses`；主目标已是 `external-addresses` 时自动不重复渲染）。

### 跟版

- `FIELD_API_IMAGE_TAG` `v0.15.0-alpha` → **`v0.16.0-alpha`**：支持分发 `external-addresses`。
- `ATLAS_IMAGE_TAG` `v0.23.0-alpha` → **`v0.25.0-alpha`**：客户外部地址导出与暴露面扩展事实 v3。

## [0.6.89-alpha] - 2026-12-28

### 修复

- `FIELD_WEB_IMAGE_TAG` `v0.21.4-alpha` → **`v0.21.5-alpha`**：跟随 `@dayu-sec/wist-atlas-graph`
  0.11.1，暴露面信息卡证据列加宽并改为两行展示，完整逐端口证据不再被截断。
- `.env.example` 与 `sys/merged_vars.yml` 同步更新。

## [0.6.88-alpha] - 2026-12-28

### 新功能

- `FIELD_WEB_IMAGE_TAG` `v0.21.3-alpha` → **`v0.21.4-alpha`**：跟随 `@dayu-sec/wist-atlas-graph`
  0.11.0，主机暴露面改为按灯塔侧网络展示「网络 / 结论 / 证据」（互联网灯塔、未标注网络、
  认领失败分类与逐端口实测汇总）。
- `.env.example` 与 `sys/merged_vars.yml` 同步更新。

## [0.6.87-alpha] - 2026-12-28

### 修复

- `FIELD_WEB_IMAGE_TAG` `v0.21.2-alpha` → **`v0.21.3-alpha`**：修复证据详情「打开正文」
  在本地文件存储（`objects.kind = file`）下返回 401 的问题（页面携带访问令牌经 BFF
  代理读取正文，再以 `blob:` URL 在新标签页打开）。
- `.env.example` 与 `sys/merged_vars.yml` 同步更新。

## [0.6.86-alpha] - 2026-12-28

### 新功能

- `ATLAS_IMAGE_TAG` `v0.22.0-alpha` → **`v0.23.0-alpha`**：云网络第一梯队 P0/P1（负载均衡、
  ENI、VPC 对等连接、云联网、NAT、网络 ACL）与 `/api/v2` 查询契约强化；列表/详情拆分、
  SQL 分页下推与 OpenAPI 纳入。
- `.env.example` 与 `sys/merged_vars.yml` 同步更新。

## [0.6.85-alpha] - 2026-12-28

### 新功能

- `ATLAS_IMAGE_TAG` `v0.21.0-alpha` → **`v0.22.0-alpha`**：暴露面扩展事实 v2 入库与主机拓扑接口新增
  `vantage_network`、`direction` 与逐灯塔 `reachability_directions[]`。
- `FIELD_WEB_IMAGE_TAG` `v0.21.1-alpha` → **`v0.21.2-alpha`**：跟随 `wist-atlas-graph` 0.10.0，
  主机暴露面信息卡与详情面板展示方向结论与灯塔侧网段。
- `.env.example` 与 `sys/merged_vars.yml` 同步更新。

## [0.6.84-alpha] - 2026-12-26

### 新功能

- `FIELD_WEB_IMAGE_TAG` `v0.21.0-alpha` → **`v0.21.1-alpha`**：跟随 `wist-atlas-graph` 0.9.0
  （主机拓扑画布）：
  - 服务实例折进服务卡（下半段列出实例监听端点），全部服务上画布，不再有「+ N 个服务」溢出卡；
  - 主机聚焦视图中暴露面信息卡右边界与卡片带对齐，整组卡片在宿主内水平居中；
  - 「全部主机」总览中共享网络改为主机上方一条横向带（网段多时横铺多列）。
- `.env.example` 与 `sys/merged_vars.yml` 同步更新。

## [0.6.83-alpha] - 2026-12-26

### 新功能

- `ATLAS_IMAGE_TAG` `v0.20.0-alpha` → **`v0.21.0-alpha`**：主机暴露面扩展事实入库（`host_exposure_extended_fact`），
  `GET /api/topology/host/{id}` 新增 `exposureFact`（监听 / 可达性 / 威胁等级 / 网络暴露等级）。
- `FIELD_WEB_IMAGE_TAG` `v0.20.1-alpha` → **`v0.21.0-alpha`**：资产拓扑画布固定 1:1、跟随 `wist-atlas-graph` 0.8.12
  （主机暴露面信息卡、主机 / 容器 / 服务信息补全）。
- `.env.example` 与 `sys/merged_vars.yml` 同步更新。

## [0.6.82-alpha] - 2026-12-23

### 修复

- `ATLAS_IMAGE_TAG` `v0.19.0-alpha` → **`v0.20.0-alpha`**：
  - 主机 `privateIps` / `ip` 优先显示端侧观测到的物理网卡地址，云侧地址补充并去重；
  - 云侧快照未覆盖的主机（IDC / 其他云账号）不再显示为空地址。
- `sys/merged_vars.yml` 与 `.env.example` 同步更新。

## [0.6.81-alpha] - 2026-12-22

### 修复

- `FIELD_WEB_IMAGE_TAG` `v0.20.0-alpha` → **`v0.20.1-alpha`**：
  - 「按软件」「动态库」点击某个结果后，运行 / 持有它的机器列表直接替换当前列表（不再追加到列表底部），可返回列表；
  - 动态库页签新增名字云（与软件云图同一套口径，已加载的动态库绿色高亮，点击查看持有机器）。
- `sys/merged_vars.yml` 与 `.env.example` 同步更新。

## [0.6.80-alpha] - 2026-12-22

### 新功能

- `FIELD_WEB_IMAGE_TAG` `v0.19.0-alpha` → **`v0.20.0-alpha`**：软件资产新增「动态库」页签，
  展示 Linux 安全相关共享库（`libssl` / `libbz2` / `libpng` 等白名单），支持按库名 / 包名 /
  路径 / 版本搜索、只看已加载过滤，并查看持有某个动态库的主机、路径、版本、包归属与进程加载情况。
- `sys/merged_vars.yml` 与 `.env.example` 同步更新。

## [0.6.79-alpha] - 2026-12-22

### 新功能

- `ATLAS_IMAGE_TAG` `v0.18.0-alpha` → **`v0.19.0-alpha`**：安全相关共享库资产（Linux `.so`）
  上报、存储与只读查询 API（`/api/hosts/{id}/libraries`、`/api/libraries*`）。
- `FIELD_WEB_IMAGE_TAG` `v0.18.0-alpha` → **`v0.19.0-alpha`**：软件资产「按软件看」新增
  软件云图导航（按机器数放大字号、对外服务高亮、点击查看运行机器）。
- `EVIDENCE_IMAGE_TAG` `v0.10.0-alpha` → **`v0.10.1-alpha`**：流记录分区按保留天数清理
  （配合下方 `FLOW_RETENTION_DAYS`）。
- `sys/merged_vars.yml` 与 `.env.example` 同步更新。

### 修复

- 接入证据服务流记录分区保留配置：新增栈变量 `FLOW_RETENTION_DAYS`（默认 30，小盘现场建议 7），
  渲染进 `wist-evidence.toml` 的 `[flow] retention_days`，证据服务 v0.10.1 起自动删除过期流分区，
  避免 `flow_window` / `flow_nic_window` / `internal_flow_session` 无限增长写满根分区。

## [0.6.78-alpha] - 2026-12-22

### 新功能

- `ATLAS_IMAGE_TAG` `v0.17.1-alpha` → **`v0.18.0-alpha`**：云资产拓扑第一梯队网络对象与关系
  （ENI / 对等连接 / 云联网 / 安全组 / NAT / 网络 ACL / 统一公网地址）及 V2 查询与拓扑 API；
  V2 列表支持精确过滤与批量地址查询。
- `FIELD_API_IMAGE_TAG` `v0.14.0-alpha` → **`v0.15.0-alpha`**：新增
  `GET /api/flows/aggregate/attributed`，为流量聚合同一读取聚合结果补充对端地址的云网络归因
  （`exact` / `ambiguous` / `unresolved`，不写回 Atlas）。
- `FIELD_WEB_IMAGE_TAG` `v0.17.1-alpha` → **`v0.18.0-alpha`**：物理层 V2 云 VPC 拓扑、
  云互联拓扑（VPC / 对等连接 / 云联网）、V2 网络对象面板与正交避障走线。
- `sys/merged_vars.yml` 与 `.env.example` 同步更新。

## [0.6.77-alpha] - 2026-12-21

### 新功能

- `FIELD_API_IMAGE_TAG` `v0.13.0-alpha` → **`v0.14.0-alpha`**：
  - 新增 `[credentials.trust_anchors]` 配置，向 cred 暴露本服务的信任证书（`GET /api/v1/internal/trust-anchors`）；
  - 依赖升级 `wist-cred-peer 0.7`。
- 新增站点变量 `FIELD_API_TRUST_ANCHOR_FILE`（默认 `/certs/public/web-ca.crt.pem`；显式留空 = 不暴露），
  渲染进 `configs/field-api/field-api.toml` 的 `[[credentials.trust_anchors]]`。
- compose 给 `field-api` 只读挂载 `./identity/web:/certs`，使 cred 可主动拉取本栈 web CA，
  消除 cred 侧 `TrustAnchorsPullUnsupported` / 404。

## [0.6.76-alpha] - 2026-12-21

### 修复

- `EVIDENCE_IMAGE_TAG` `v0.9.0-alpha` → **`v0.10.0-alpha`**：0.6.74 起证据配置的 `allowed_kinds` 已含
  `agent_diagnose_report` / `watch_flow_report`，但证据镜像仍是 0.9.0，旧镜像会因未知 kind 拒启，
  导致栈升级时 `evidence` 健康检查失败并回滚。升级到 0.10.0 后与配置对齐。

## [0.6.75-alpha] - 2026-12-20

### 打包

- 部署包内置 `wist-pki` 预编译件：`bin/<triple>/wist-pki`（`v0.2.1`，覆盖
  `x86_64-unknown-linux-musl` / `aarch64-unknown-linux-musl` / `aarch64-apple-darwin`），
  `sys/scripts/init-web-tls.sh` 现场无需在部署机装 Rust 或 `cargo install`。
- CI Verify 回归测试也改用同一份下载的 `wist-pki` 资产（不再 `cargo install`）。

## [0.6.74-alpha] - 2026-12-20

**跟版 field-api 0.13.0-alpha：trust bundle 消费、issuer keyset / P-384。**

- `FIELD_API_IMAGE_TAG` `v0.12.1-alpha` → **`v0.13.0-alpha`**：
  - 新增 `[trust]` 配置消费 cred 经 peer 推送的 trust bundle / issuer keyset；
  - 凭据与 trust bundle 验签支持 P-384（保留 Ed25519 兼容）；
  - `[init]` 支持固定入口叶子证书指纹 `expected_cred_cert_sha256`。
- 新增站点变量：`FIELD_API_CRED_EXPECTED_CERT_SHA256`、`FIELD_API_TRUST_BUNDLE_FILE`、
  `FIELD_API_TRUST_BUNDLE_PUBLIC_KEY_FILE`、`FIELD_API_TRUST_SERVICES`，
  渲染进 `configs/field-api/field-api.toml` 与 `configs/field-api/cred.toml`；
  compose 增加 trust bundle 状态目录挂载（与 `FIELD_API_STORE_DIR` 同一宿主目录）。
- `sys/scripts/init-stack.sh`：cred 材料自检在 `issuer-root.pub` 缺失时提示重新接入 / 导出；
  自注册提示补充“注册后重启一次以加载 trust-bundle-signing.pub / issuer-root.pub”。
- **前端 TLS 证书生成统一到 `wist-pki` CLI**（新生成 CA / 叶证书一律 ECDSA P-384；
  已有 RSA CA / 叶继续复用，换域名只重签叶）；CI Verify 安装固定版本 `wist-pki 0.2.0`。
- 证据服务 `allowed_kinds` 增加 `agent_diagnose_report` 与 `watch_flow_report`（与 evidence 0.9.0 对齐）。
- 新增回归测试：`dev/tests/web-tls-p384.test.sh`、`dev/tests/trust-bundle-config.test.sh`。

## [0.6.73-alpha] - 2026-12-18

**安全访问环境单元允许重名（可建多个「线上」）。**

- `ATLAS_IMAGE_TAG` `v0.16.0-alpha` → **`v0.17.1-alpha`**：
  - 安全访问单元（环境单元）的名称允许同租户重复，移除旧的 `secure_access_unit` 名称唯一索引（迁移 0030）；
  - 同时跟入 0.17.0 的进程调查扩展事实并入进程视图。
- `FIELD_WEB_IMAGE_TAG` `v0.17.0-alpha` → **`v0.17.1-alpha`**：
  - 安全访问页新建/编辑环境单元不再拦截重名；系统单元/业务单元仍保持名称唯一校验。

## [0.6.72-alpha] - 2026-12-18

**数据分发的中心 HTTPS 信任锚支持。**

- `FIELD_API_IMAGE_TAG` `v0.12.0-alpha` → **`v0.12.1-alpha`**：
  - `distribution.toml` 支持可选 `ca_file`（私有 CA PEM），作为分发 HTTP 客户端的额外信任锚。
- 新增 `DISTRIBUTION_CA_FILE` 站点变量并渲染到 `configs/field-api/distribution.toml`；留空 = 只信任系统根。

## [0.6.71-alpha] - 2026-12-18

**新增数据分发：field-api 按客户把安全访问单元 / ZTNA 资产模型推送到中心快照，前端新增调用历史页。**

- `FIELD_API_IMAGE_TAG` `v0.11.0-alpha` → **`v0.12.0-alpha`**：
  - 新增独立分发配置 `distribution.toml`（`WIST_FIELD_DISTRIBUTION_CONFIG` 覆盖或主配置同目录），
    `[[targets]]` 支持 `secure-access-units` / `ztna-asset-model`；
  - 定时（`interval_secs`，默认 300）与手动（`POST /api/distribution/run`）按
    `[evidence].allowed_tenants` 逐客户推送到 `PUT /api/v1/open/atlas/snapshots/{kind}?tenant=<cust_id>`；
  - 历史落盘并新增 `GET /api/distribution/history`（不回显 token）。
- `FIELD_WEB_IMAGE_TAG` `v0.16.2-alpha` → **`v0.17.0-alpha`**：
  - 新增「数据分发」页（`#/distribution`）：分发目标、调用历史与「立即分发」。
- 新增 `sys/configs/field-api/distribution.toml.tpl` 与变量 `DISTRIBUTION_*`
  （`DISTRIBUTION_SNAPSHOT_BASE_URL` 为空 = 不启用；中心令牌走 `.wist/sec-value.yml` 的 `SEC_CENTER_API_TOKEN`）；
  `sys/merged_vars.yml` 与 `.env.example` 同步。

## [0.6.70-alpha] - 2026-12-17

**跟版流记录 v2 与内网关注采集（#68 / 流发起方语义）。**

- `EVIDENCE_IMAGE_TAG` `v0.8.0-alpha` → **`v0.9.0-alpha`**：
  - 接受 v2 流记录（`wist.host_flow/v2` / `wist.nic_flow/v2`：连接来源三字段 + `tcp_flags`）
    并与 v1 双读；`/internal/flows` 与聚合查询新增来源筛选与边级 `initiator`；
  - 新增 `wist.internal_flow/v1` 内网关注会话入库（独立表 `internal_flow_session`、
    迁移 `0008`）与读端点 `GET /internal/flows/internal`（时间窗重叠、`rule_id` 等筛选）。
- `FIELD_API_IMAGE_TAG` `v0.10.0-alpha` → **`v0.11.0-alpha`**：
  - 新增 `GET /api/flows/internal` 代理与 OpenAPI `InternalFlowRow` / `InternalFlowPage`；
  - OpenAPI 同步流记录 v2 字段与来源筛选参数。
- `FIELD_WEB_IMAGE_TAG` `v0.16.1-alpha` → **`v0.16.2-alpha`**：
  - 同步流记录 v2 / 内网关注会话类型与 `listInternalFlows()` 客户端封装（无页面改动）。
- `sys/merged_vars.yml` 与 `.env.example` 同步 tag。

## [0.6.69-alpha] - 2026-12-17

**修复升级时把现场运行数据拷进代码快照的问题。**

- `sys-prj.yml` 把 `customers/`、`data/`、`harvest-run/` 纳入 `ignore` 与 `protect`：
  - `gops prj upgrade` 不再把这几个目录（含十几 GB PG 数据）拷入 `pre-upgrade` 代码快照；
  - 升级失败回滚时不再删除/重写现场数据；
  - 保留 `0.6.68-alpha` 的前端 `v0.16.1-alpha` 跟版（流量拓扑边标注修复）。

## [0.6.68-alpha] - 2026-12-17

**修复流量拓扑主机↔对端图的边标注重叠。**

- `FIELD_WEB_IMAGE_TAG` `v0.16.0-alpha` → **`v0.16.1-alpha`**：
  - 同一对端的多个协议/端口合并成一条视觉边，原始明细保留在悬停提示与点击面板；
  - 边标注改为贴近对端右侧、随对端行竖排展开，不再在主机中线附近挤成一团；
  - 节点悬停不再重复显示同一 IP。
- `sys/merged_vars.yml` 与 `.env.example` 同步 tag。

## [0.6.67-alpha] - 2026-12-17

**跟版主机流量拓扑：主机↔对端图、atlas 拓扑叠加、时间线与 Top-N。**

- `EVIDENCE_IMAGE_TAG` `v0.7.1-alpha` → **`v0.8.0-alpha`**：
  - 新增 `GET /internal/flows/aggregate`（按主机/对端/协议/对端端口聚合 in/out 字节、包、窗口数，
    返回 Top-N 边 + 时间桶 + 覆盖标记）；`min_bytes` 只隐藏低阈值边，不丢数据；
  - `/internal/flows` 与聚合查询新增 `port` / `peer_port` 筛选（边下钻到明细窗口）。
- `FIELD_API_IMAGE_TAG` `v0.9.0-alpha` → **`v0.10.0-alpha`**：
  - 新增 `/api/flows/aggregate` 透传；`/api/flows` 透传 `port` / `peer_port`；OpenAPI 同步登记。
- `FIELD_WEB_IMAGE_TAG` `v0.15.1-alpha` → **`v0.16.0-alpha`**：
  - 新增「流量拓扑」页面（`#/flow-topology`）：主机↔对端图、atlas 拓扑叠加（网域→网段→主机，
    外部对端归 Internet / 未匹配 / EIP）、时间线、对端与端口 Top-N；
  - 默认隐藏 1 KB 以下小流量（可展开），支持 /24 折叠、点击边下钻明细与点击对端反查主机，
    筛选条件同步 URL，公网面 / 全流量面不混算。
- `sys/merged_vars.yml` 与 `.env.example` 同步三个 tag。

## [0.6.66-alpha] - 2026-12-16

**跟版主机上的服务清单与主服务 TOP3。**

- `ATLAS_IMAGE_TAG` `v0.15.0-alpha` → **`v0.16.0-alpha`**：
  - 新增 `GET /api/hosts/{id}/services`（去重服务清单 + 主服务 TOP3 打分）；
  - 新增 `GET /api/topology/host/{id}/services`（主机 → 服务简化拓扑）；
  - 主机拓扑服务节点补 `primary_rank` / `primary_score` / `primary_reasons`。
- `FIELD_WEB_IMAGE_TAG` `v0.15.0-alpha` → **`v0.15.1-alpha`**：
  - 依赖 `@dayu-sec/wist-atlas-graph` `0.8.11`：主机服务简化图、主服务置顶与徽标；
  - 画布面包屑旁新增「服务」切换按钮，主机详情展示服务清单；
  - 资产拓扑顶栏布局调整。
- `sys/merged_vars.yml` 与 `.env.example` 同步两个 tag。

## [0.6.65-alpha] - 2026-12-15

**跟版主机公网 IP 在 VPC 拓扑中的展示。**

- `ATLAS_IMAGE_TAG` `v0.14.0-alpha` → **`v0.15.0-alpha`**：
  - 主机拓扑节点新增 `publicIps`（WanIP 列表），空列表不下发；
  - 供 VPC 拓扑主机卡展示普通公网 IP。
- `FIELD_WEB_IMAGE_TAG` `v0.14.0-alpha` → **`v0.15.0-alpha`**：
  - VPC 拓扑主机卡新增普通公网 IP（WanIP）蓝色高亮行（依赖 `@dayu-sec/wist-atlas-graph` `0.8.10`），
    弹性公网 IP 保持黄色，同地址不重复；
  - 图下方新增「图外公网入口」汇总条：列出绑定 NAT 网关 / 负载均衡、主机未入库与未绑定的
    公网 IP 及目标 ID，可跳至「公网 IP」台账对账。
- `sys/merged_vars.yml` 与 `.env.example` 同步两个 tag。

## [0.6.64-alpha] - 2026-12-15

**跟版 atlas 0.14.0：主机单值主地址字段。**

- `ATLAS_IMAGE_TAG` `v0.13.0-alpha` → **`v0.14.0-alpha`**：
  - `/api/hosts` 增加 `ip`（`privateIps` 首项）与 `publicIp`（`publicIps` 首项），
    无地址时返回 `null`；主机拓扑节点 DTO 同步输出；
  - 补齐 `wist-agentd#62` 资产字段反馈。
- `sys/merged_vars.yml` 与 `.env.example` 同步 tag。

## [0.6.63-alpha] - 2026-12-15

**跟版公网 IP 接口正名与主机子网摘要。**

- `ATLAS_IMAGE_TAG` `v0.12.1-alpha` → **`v0.13.0-alpha`**：
  - `/api/hosts` 增加 `subnetExternalRef` / `subnetName`；
  - `/api/elastic-ips` 正名为 `/api/public-ips`（响应键 `publicIps`），同时返回 EIP 与普通公网 IP；
  - 补齐/保留子网 `networkAclId`，退役子网不再出现在主机摘要。
- `FIELD_WEB_IMAGE_TAG` `v0.13.1-alpha` → **`v0.14.0-alpha`**：
  - 公网 IP 列表改接 `/api/atlas/public-ips`，新增「类型」列区分弹性公网 IP 与普通公网 IP。
- `sys/merged_vars.yml` 与 `.env.example` 同步 tag。

## [0.6.62-alpha] - 2026-12-14

**跟版证据服务 0.7.1：修复主机流量累计计数的大表扫描。**

- `EVIDENCE_IMAGE_TAG` `v0.7.0-alpha` → **`v0.7.1-alpha`**：
  - `GET /internal/flows/stats` 的累计计数改为写入时维护的小表，读取 O(1)；
  - 修复首次读扫全部分区表导致的慢查询与请求重试风暴（PG 打满、证据读端点/写探针超时）。
  - 升级注意：evidence 启动时迁移 `0006` 会一次性扫描历史流表回填计数，数据量大时首次启动稍慢（只做一次）。
- `sys/merged_vars.yml` 与 `.env.example` 同步 tag。

## [0.6.61-alpha] - 2026-12-14

**跟版 atlas 端点服务身份归一与前端结构图正交走线。**

- `ATLAS_IMAGE_TAG` `v0.12.0-alpha` → **`v0.12.1-alpha`**：
  - 端点服务按业务身份归一：容器绑定的软件包名优先、镜像仓库名兜底，
    同一容器内的多个进程合并到同一服务实例；身份变更时关闭旧的发现绑定与端点，
    旧服务不再残留在主机 / 业务单元拓扑里。
- `FIELD_WEB_IMAGE_TAG` `v0.13.0-alpha` → **`v0.13.1-alpha`**：
  - 业务单元结构图改为正交 A* 走线（避让卡片、相邻层同列直连，不再括号状折返）；
  - VPC 拓扑画布高度自然撑开，并跟进 `@dayu-sec/wist-atlas-graph` `0.8.9` 的
    多 VPC 2D 装箱版式。
- `sys/merged_vars.yml` 与 `.env.example` 同步两个 tag。

## [0.6.60-alpha] - 2026-12-14

**修复 macOS 上升级回滚：密钥文件权限不再退回 0644。**

- `sys/scripts/init-stack.sh` 的 `align_ro_perms` 在无法把属组改成容器 gid（macOS 需要 root）时，
  以前会退回 `0644`，与 `sys-prj.yml: secrets.mode = "0640"` 冲突，导致 `gops prj upgrade`
  在 `up` 阶段被门禁拦下并整栈回滚。
- 现在文件保持声明的 **0640**（不放宽到 other）；目录仍退回 0755 只为可遍历。
  属组对齐交给 `gops sec fix` / `gops sys perms --apply`（Linux），提示语同步更新。
- 升级注意：macOS 上若上次升级留下 0644，本版本 localize 会把它收回 0640；
  需要对齐属组的 Linux 现场先跑一次 `gops sec fix`（幂等）。

## [0.6.59-alpha] - 2026-12-14

**跟版三级安全访问与接口自检。**

- `ATLAS_IMAGE_TAG` `v0.11.1-alpha` → **`v0.12.0-alpha`**：
  - 新增安全访问系统（系统单元 → 环境单元 → 主机）与 ZTNA 资产模型导出
    `GET /api/export/ztna/asset-model`（`schema_version=2`、`snapshot_etag`、304）；
  - **破坏性**：安全访问单元 `externalId` → `code`（节点 id 仍是 `sau:<code>`）。
- `FIELD_API_IMAGE_TAG` `v0.8.9-alpha` → **`v0.9.0-alpha`**：
  `/api/api-status` 补齐 `enabled` / `listen_addr` / `credentials_enabled` / `openapi`；
  `/api/api-self-check` 增加无令牌基线（`no_token`）、`base_url` 与 4 KB 截断；
  新增安全访问系统 CRUD 代理；探活 / 上游 client `no_proxy()`。
- `FIELD_WEB_IMAGE_TAG` `v0.12.2-alpha` → **`v0.13.0-alpha`**：
  安全访问页三级布局与 `code` 命名；接口可用性页 KPI + 执行自检（token 输入 / 结果表 /
  结论），整页优先走 `api-status` 单快照。
- `sys/merged_vars.yml` 与 `.env.example` 同步三个 tag。

## [0.6.58-alpha] - 2026-12-13

**跟版分组名唯一：atlas 0.11.1 / 前端 0.12.2。**

- `ATLAS_IMAGE_TAG` `v0.11.0-alpha` → **`v0.11.1-alpha`**：安全访问单元与业务单元的名称在租户内唯一。
  升级启动时自动把历史重名确定性改成 ` (2)` / ` (3)`；新建 / 重命名撞名返回 `409`。
- `FIELD_WEB_IMAGE_TAG` `v0.12.1-alpha` → **`v0.12.2-alpha`**：业务单元 / 安全访问单元新建与重命名
  先查同名，命中直接提示，不再提交必然失败的请求。
- 唯一性只约束**生效中**的单元；退役单元保留原名作为历史记录，退役后仍可重建同名单元。

## [0.6.57-alpha] - 2026-12-13

**跟版前端 0.12.1：安全访问页预取生效集合、成员表显示解析地址。**

- `FIELD_WEB_IMAGE_TAG` `v0.12.0-alpha` → **`v0.12.1-alpha`**。
- 「生效 IP」页签不再在未加载时误显示 0；成员表新增「生效地址」列（主机成员直接看到解析出的 IP）。
- 「剔除」改名为「不再导入」，与「移出」的区别写在按钮提示与页内说明里。

## [0.6.56-alpha] - 2026-12-13

**跟版安全访问单元：atlas 0.11.0 / BFF 0.8.9 / 前端 0.12.0。**

- `ATLAS_IMAGE_TAG` `v0.10.1-alpha` → **`v0.11.0-alpha`**：新增安全访问单元与 pinned 快照。
- `FIELD_API_IMAGE_TAG` `v0.8.8-alpha` → **`v0.8.9-alpha`**：安全访问单元的 BFF 代理（含 `/pin`）+ 接口快照。
- `FIELD_WEB_IMAGE_TAG` `v0.11.0-alpha` → **`v0.12.0-alpha`**：新增「安全访问」页（成员 / 未纳入 / 生效 IP / 导入）。
- 升级后可在页面「安全访问」建单元、从业务单元导入主机、确认快照；空集合仍然表示拒绝全部。

## [0.6.55-alpha] - 2026-12-13

**跟版 atlas 0.10.1：结构图不再把退役的网段画回来。**

- `ATLAS_IMAGE_TAG` `v0.10.0-alpha` → **`v0.10.1-alpha`**。
- 端侧先报的子网在云侧台账接手后会被退役，结构图以前会把它和云侧真名并排画出来
  （同一个 CIDR 看着像两张网，还会带出兜底域 `default`）；现在只画现役网段。

## [0.6.54-alpha] - 2026-12-13

**跟版 BFF 0.8.8：业务单元可以建了。**

- `FIELD_API_IMAGE_TAG` `v0.8.7-alpha` → **`v0.8.8-alpha`**。
- 页面上的「创建 / 改名 / 退役单元」和「把主机归进单元」不再报 `Method Not Allowed (405)`：
  BFF 以前对 `/api/atlas/*` 只放行 GET，写请求一律被挡。
- 写操作可按角色收紧（`atlas.write_roles`），不配则与旧部署行为一致。

## [0.6.53-alpha] - 2026-12-13

**跟版 atlas 0.10.0 / field-web 0.11.0：业务单元结构图。**

- `ATLAS_IMAGE_TAG` `v0.9.14-alpha` → **`v0.10.0-alpha`**；`FIELD_WEB_IMAGE_TAG`
  `v0.10.1-alpha` → **`v0.11.0-alpha`**。
- 业务单元默认进**结构视图**：网域 → 网段 → 主机 → 服务 四列，服务按接入 / 应用 /
  中间件 / 数据 / 平台 / 其他分带；竖线走列间、横线走层间，每口竖井聚成按条数变粗的
  线束，不再穿过卡片。鼠标停在节点上，只亮它相关的那串链路。
- 服务分层用 atlas 新输出的 `properties.ports`（服务在所有归属主机上的端口并集），
  名字认不出来的服务也能靠端口归位。
- 「业务单元维护」（建单元 / 归主机）从结构页移出，单独占 `/business/units`；结构页
  右上角换成带图标的主按钮，维护页反向也加了「结构视图」入口。
- 容器 / Pod 里的服务在业务单元里不再整片消失（atlas 侧按进程 / 容器 / Pod 三类
  解析实例归属）。

### 注意

- atlas 迁移 `0022`–`0024` 纯增量（建表 / 加列 / 唯一索引归一），升级无需手工动数据。
- 业务单元仍只能手工建；CMDB 自动导入还是空位。结构图单次最多展开 200 台主机，
  超出时接口会带 `truncated` 标记，页面不提示。

## [0.6.52-alpha] - 2026-12-12

**跟版 atlas 0.9.14：资产台账字段与端口台账接口。**

- `ATLAS_IMAGE_TAG` `v0.9.13-alpha` → **`v0.9.14-alpha`**。atlas 侧新增：
  - 主机云属性：`privateIps` / `publicIps` / `ipv6Addresses` / `region` / `zone` /
    `vpcExternalRef` / `cpuCoreNum` / `memoryMib` / `securityGroupIds` / `tags` /
    `chargeType` / `project*`（`memoryMib` 统一 MiB，`0` 视作未知输出 `null`；
    `cpuCoreNum` 是厂商原值，不可跨云比较）；
  - EIP：`addressType` / `region` / `provider`；
  - 网络域 / 网段：`region` / `zone` / `routeTableId` / `networkAclId` / `tags`，
    列表开始输出 `kind`；
  - 软件部署位：`listeners[]`。
- 新增两个读接口：`GET /api/software/deployments`（跨主机软件平表）、
  `GET /api/endpoints`（按主机 / 服务 / 端口 / 协议筛的端口台账，含
  `addressScope` / `scope` 派生字段）。
- `.env.example` 同步（`dev/tests/env-example-drift.test.sh` 门禁）。

### 注意

- 迁移 `0018`–`0021` 纯增列（`ADD COLUMN IF NOT EXISTS`），升级无需手工动数据。
- **WanIP 不再进 EIP 台账**：历史 WanIP 行标 `stale_at`（不删行），公网地址由
  `host.publicIps` 表达，且 `publicIps` 只含 WanIP（EIP 地址不再重复写进主机属性）。
- 修复真库上带 `jsonb` 列的读接口（主机 / 网络 / 软件列表）在 PostgreSQL 上
  直接 500 的问题。

## [0.6.51-alpha] - 2026-12-11

**跟版前端 0.10.1：筛选条布局重排。**

- `FIELD_WEB_IMAGE_TAG` `v0.10.0-alpha` → **`v0.10.1-alpha`**：「实时流量」「按主机看流量」
  「谁连过这个地址」三处筛选条改为按内容宽度排列（下拉贴合选项文字、输入框占剩余宽度、
  放不下自动换行、查询 / 反查按钮靠右），修掉 7 个筛选字段套 4 列网格时的错位。
- `.env.example` 同步（`dev/tests/env-example-drift.test.sh` 门禁）。

### 注意

- 仅前端展示层调整；BFF、证据服务与数据口径均未变。

## [0.6.50-alpha] - 2026-12-11

**跟版前端 0.10.0 / BFF 0.8.7：「实时流量」与「主机流量」可选观测面。**

- `FIELD_WEB_IMAGE_TAG` `v0.9.0-alpha` → **`v0.10.0-alpha`**：两页加「平面」筛选
  （公网面 / 全流量面 / 两个面都看）；行内网卡下标注该行属于哪个面；对端反查只允许
  单个平面（两个面在同一个对端上会有逐字相同的窗口，不得相加）；口径与空态文案跟着面变。
- `FIELD_API_IMAGE_TAG` `v0.8.6-alpha` → **`v0.8.7-alpha`**：OpenAPI 文档补 `plane`，
  行为无变化（BFF 一直原样透传）。
- `.env.example` 同步（`dev/tests/env-example-drift.test.sh` 门禁）。

### 注意

- 本栈证据服务已是 0.7.0（上一个版本），页面切换到「全流量面」才能看到
  `wist.nic_flow/v1`；站点还需要 wparse 的 `ln` 分组向 field 投递（现场配置）。

## [0.6.49-alpha] - 2026-12-11

**跟版证据服务 0.7.0：网卡全流量记录（`wist.nic_flow/v1`）开始入库。**

背景：平台的「指定网卡」面（`InterfaceFlow`）产出 `wist.nic_flow/v1` 记录，之前证据服务只认
`wist.host_flow/v1`，这类记录会被整条拒收 —— 表现为「数据面落了盘、页面一条也查不到」。

- `EVIDENCE_IMAGE_TAG` `v0.6.1-alpha` → **`v0.7.0-alpha`**。
- 证据服务启动时自动跑迁移 `0005`：**只新建** `flow_nic_window`（表/分区/索引），
  `flow_window` 不动 —— 回滚到 0.6.x 安全，只是不再写入全流量面。
- 查询默认仍是 `plane=internet`，现有页面/调用方行为**不变**；`full` / `all` 是显式参数，
  等 `wist-field-api` / `wist-field-web` 跟上后再对外暴露。
- `.env.example` 同步（`dev/tests/env-example-drift.test.sh` 门禁）。

### 注意

- 想看 `wt0` 的记录，还差两步：站点 wparse 的 `ln` 分组向 field 投递（现场配置，
  种子刻意不带），以及前端按平面筛选。本版只解决「能不能存」。

## [0.6.48-alpha] - 2026-12-08

**看板的「采集目标」不再把丢弃算进去。** `wist-field-api` **v0.8.6-alpha**：以前
`succeeded + failed + dropped` 全累加进「采集目标」，丢弃 150 个时那一列会从 153 涨到 303；
现在只算真正试过的（`succeeded + failed`），丢弃仍单列一列。

配套 `wist-agentd` **v0.58.7-alpha**：`dropped` 每轮都上报（含 0），恢复后「丢弃」立即归零，
不再挂着最后一次非零值等 VM 的 lookback 过期。agentd 不随栈发布，需要单独升级主机上的 agent。

## [0.6.47-alpha] - 2026-12-07

**数据库从中间件里拆出来，单开一个 tab。** `wist-field-web` **v0.9.0-alpha**：顶部变成
主机 → 服务 → 中间件 → 数据库；中间件只留 Kafka broker 卡与容器表，数据库按引擎分段
（PostgreSQL / MySQL / Doris），角标写「N 实例 · N 在线」。卡片头右侧加主机名，
技术 id 收进悬浮提示。

## [0.6.46-alpha] - 2026-12-07

**atlas 跟着修「有克隆机的站点起不来」。** `wist-atlas` **v0.9.13-alpha**：迁移是每次启动全量重放的，
而 `0001` 里留着 `machine_id` 的唯一索引 —— `0017` 把它删掉之后，下一次启动 `0001` 又建回来；
库里只要有克隆机（多台共用一个 `/etc/machine-id`）就撞 `23505`，`0001` 整份 batch 回滚，
atlas 无限重启、拓扑页空白（97 上三台机共用 `fd410411…` 就是这样）。现在 `0001` 不再建
那条唯一索引，`machine_id` 的索引统一归 `0017`（租户内普通索引）。升级后无需手工动数据：
`0017` 会删掉残留的唯一索引并建好普通索引，克隆机继续按 `cloud_instance_id` 各占一行。

## [0.6.45-alpha] - 2026-12-07

**中间件的数据库也按实例画卡。** `wist-field-web` **v0.8.0-alpha**：MySQL / PostgreSQL /
Doris 在「运行指标 → 中间件」里从一张「指标名 × 值」的大表改成**一实例一张卡**，与 Kafka
broker 卡同一套视觉——在线、连接（带饱和度条）、锁与阻塞、检查点、WAL / IO、容量与内存，
明细收进「全部指标」折叠区。PG 一个实例 246 条序列（其中 42 条是可汇总的 IO）不再摊开。
多序列指标先收敛再上图（IO 按 `op`、连接按 `state`，发生 buffer 驱逐时额外露一项）；
per-table / per-slot 这类一个实例多条序列的指标不冒充整库读数，只留在明细里。
中间件 tab 角标从只看 broker 改成「N broker · N 库」，纯数据库站点不再显示「采集未开」。

## [0.6.44-alpha] - 2026-12-06

**导航里去掉了「安全设备」占位页。** `wist-field-web` **v0.7.15-alpha**：
该页的能力广告 / 设备状态 / readback 都还没定，留着只会被读成「功能在、没数据」；
概览的数据域卡从 4 张变 3 张。

**资产拓扑不再把装了 agentd 的主机显示成「无 Agent」。** `wist-atlas` **v0.9.12-alpha**：
镜像克隆的机器共用同一个 `/etc/machine-id`，以前按它归并后只剩一台主机、其余几台的
快照被并走。现在按 `cloud_instance_id → hardware_uuid → machine_id → host_name`
强证据优先归并，`machine_id` 撞车但云实例不同就保留两台；进程 / 容器 / 端点 / 软件
按本帧解析出的主机归属，不再挂到「第一台」上。升级后第一次启动会自动跑迁移 `0017`。

升级：`gops prj upgrade wist-field-stack 0.6.44-alpha`。

## [0.6.43-alpha] - 2026-12-06

**看板能单独看到主机流量的入库了。** `wist-field-web` **v0.7.14-alpha** +
`wist-field-api` **v0.8.5-alpha** + `wist-evidence` **v0.6.1-alpha**：

- 「数据进来没有」新增第 4 条通道「主机流量」（累计条数 + 最后一次写入 + 新鲜度）；
  证据服务新端 `/internal/flows/stats` 用进程内计数，首次读用一次 `count(*)` 对齐基线。
- 软件资产筛选条重做（修掉复选框被全局输入框基线打坏、筛选器套两层框），
  版本分布改胶囊、数字列右对齐；运行指标页签补上数据库家族计数。
- 升级：`gops prj upgrade wist-field-stack 0.6.43-alpha`。

## [0.6.42-alpha] - 2026-12-06

**换层不再把主机画没，公网 IP 改黄块。** `wist-field-web` **v0.7.13-alpha**（图谱内核
v0.8.8）：切到容器桥 / overlay 时等这一层的列表到齐再重画，不再用旧域列表去取新层的图
（云 VPC 在新层下全是空壳，兜底域反而被漏掉）；主机卡上的 EIP 标签由 rose 改为 yellow，
红色只留给异常；去掉「VPC 拓扑」卡片下的长说明。
升级：`gops prj upgrade wist-field-stack 0.6.42-alpha`。

## [0.6.41-alpha] - 2026-12-06

**网络层选择器挪到了显眼位置。** `wist-field-web` **v0.7.12-alpha**：「网络层」下拉从页头
挪到 tab 行右侧，并补上可见标签，切 tab / 看拓扑时一直在视线里；窄窗口也不用回页头找。
升级：`gops prj upgrade wist-field-stack 0.6.41-alpha`。

## [0.6.40-alpha] - 2026-12-06

**网络层的选择写进了地址栏。** `wist-field-web` **v0.7.11-alpha**：
`#/network/topology?layer=container` 刷新 / 分享都回到同一层，切 tab 保留已选层；
物理层是默认值，不写进 URL。升级：`gops prj upgrade wist-field-stack 0.6.40-alpha`。

## [0.6.39-alpha] - 2026-12-06

**网络资产页可以分层看了。**

- `wist-field-web` **v0.7.10-alpha**：右上角新增「网络层」选择（物理 / 容器桥 / VPN overlay），
  默认物理层。列表、VPC 表、子网 tab、全视角画布都按同一层重取；容器桥与隧道不再和
  物理网络混在一张图里。
- 升级：`gops prj upgrade wist-field-stack 0.6.39-alpha`。

## [0.6.38-alpha] - 2026-12-06

**认领修复补到生产路径。** `wist-atlas` **v0.9.11-alpha**：async 路径同样不推进
云子网的 `miss_count` / `ingest_scope`（0.9.10 只改了 sync）。升级：
`gops prj upgrade wist-field-stack 0.6.38-alpha`。

## [0.6.37-alpha] - 2026-12-06

**端侧发现的机器回到它所在的 VPC，拓扑里不再有「同一个网段两份」。**

- `wist-atlas` **v0.9.10-alpha**：
  - **唯一 CIDR 认领**：端侧的物理网段如果全局恰好对应一个活着的云子网，直接关联
    到那个子网（不改归属、不推进它的退役计数）。`vpc-lab` / `vpc-ops` / `vpc-sec`
    会重新看到它们的主机。两个 VPC 用同一个 /24 时不猜，仍留在兜底域。
  - 没有关联的段只有云子网算物理层；端侧段没人挂着就从视图消失（按空闲窗口退役）。
  - 迁移 `0016`：把 `veth*` / `cali*` / `kube-*` 这些每端点网卡的历史关联封口。
- 升级：`gops prj upgrade wist-field-stack 0.6.37-alpha`。
  升级后主机按各自的上报节奏（5 分钟到几小时）陆续回到 VPC，不用手工干预。

## [0.6.36-alpha] - 2026-12-06

**拓扑不再把 docker 网桥和 VPN 当成「子网」。**

- `wist-atlas` **v0.9.9-alpha**：网络观测按层分开：
  - `physical`：`eth0` / `en0` / `bond0` 这些主机真实接的网络；
  - `container`：`docker0` / `br-*` / `cni0` / `nerdctl0` / `safeline-*` 这些容器运行时造的桥；
  - `overlay`：`wt0` / `wg0` / `tun*` / `tailscale*` 这些隧道 / VPN。
  拓扑默认只看物理层，兜底域里那 11 个 `docker0` / `br-*` / `wt0` 不再出现。
  `veth*` / `cali*` / `kube-*` 这类每端点噪声仍然不建段。
- 接口：`/api/network-domains?layer=container|overlay` 可以单独看另外两层（默认 `physical`）。
- 升级会跑迁移 `0015_network_layer`（加列 + 按网卡名回填 + 索引），
  现场已有的关联会被自动归类，不需要手工处理。

## [0.6.35-alpha] - 2026-12-06

**域的主机数与它下面列出的子网口径一致。**

- `wist-atlas` **v0.9.8-alpha**：`/api/network-domains` 的域级 `hostCount` 只数落在
  **未退役子网**上的主机。以前会统计「只挂在已退役子网上的现役主机」，导致
  「域 5 台 / 子网相加只有 4 台」，而那台机在页面上一个子网卡都找不到。
  `include_stale=true` 时退役子网与它的主机一起算回来。
- 升级：`gops prj upgrade wist-field-stack 0.6.35-alpha`。

## [0.6.34-alpha] - 2026-12-06

**VPC 页面不再变空：端侧帧不会把云子网搬进兜底域。**

- `wist-atlas` **v0.9.7-alpha**：按 CIDR 合并子网只在**同一域内**生效。0.9.3 把端侧
  「主机地址/掩码」归一化后，`10.118.0.0/24` 与云上 vpc-lab 的子网字符串相等，
  端侧帧会把段归属改写成 `default` —— 现场 vpc-dev / vpc-lab / vpc-ops / vpc-sec
  因此变成「0 子网 · 0 台主机」，主机全显在兜底域里。云子网仍按 `SubnetId` 匹配。
- 升级：`gops prj upgrade wist-field-stack 0.6.34-alpha`。
  已存在的 5 个被搬走的子网需要一次性回迁（见发布记录），或等下一次云采集快照自动挂回。

## [0.6.33-alpha] - 2026-12-06

**生产者消失后留下的无主子网会自动清理。**

- `wist-atlas` **v0.9.6-alpha**：端侧子网新增空闲窗口兜底 —— 没有任何现役主机挂着、
  且 24h 没被上报过的端侧段，三帧后退役。以前清扫只看「本帧的 scope」，agent 卸载 /
  主机下线后那些段会一直挂在兜底域里。还在上报或有主机关联的段不受影响。
- 升级：`gops prj upgrade wist-field-stack 0.6.33-alpha`。升级后兜底域的空段会在
  几帧（约 15 分钟）内消失，不用手动清库。

## [0.6.32-alpha] - 2026-12-06

**建段的归一化补齐了两个后门，子网主机数不再重复。**

- `wist-atlas` **v0.9.5-alpha**：只给 `cidr`（无 `ip` + `prefix`）的上报现在也会归一化成
  网络地址 —— 以前这些入口会把 `10.168.0.97/24` 原样当段身份，同一个 /24 又被拆成
  一台机一个；虚拟网卡作为独立事实上报时不再建段（该帧按「没观测网段」处理，不会误
  退役真实网卡的段）。子网 `hostCount` 改为按主机去重，与域级口径一致。
- 升级：`gops prj upgrade wist-field-stack 0.6.32-alpha`。

## [0.6.31-alpha] - 2026-12-06

**兜底域的旧段会自动退役了。**

- `wist-atlas` **v0.9.4-alpha**：端侧段（没有云账号）在同一生产者下已经没有任何**现役**
  主机挂着时，连续 3 帧后退役。以前子网清扫只认 `cloud_account`，主机消失后它留下的段
  永远活着 —— `default` 域因此堆了上百个「一台机一个」的旧段。
  已退役主机的敞开关联不算「还有人挂着」。
- 升级：`gops prj upgrade wist-field-stack 0.6.31-alpha`。升级后旧段会按帧自动消失，
  不用手动清库。

## [0.6.30-alpha] - 2026-12-05

**兜底域里的「子网」不再是一台机一个，k8s 节点的 ClusterIP 也不上图了。**

- `wist-atlas` **v0.9.3-alpha**：建段时把 `ip & mask` 归一化成网络地址（以前拿
  「主机地址/掩码」当中段身份，同一个 /24 被拆成每台机一个）；跳过
  `kube-ipvs0` / `tunl*` / `veth*` / `cni*` / `cali*` / `flannel*` / `virbr*` 等虚拟网卡。
- `wist-field-web` **v0.7.9-alpha**：全视角的主机数改取合并图的 `metadata.hostCount`
  （以前多网卡主机重复计数，21 台报成 85 台）；宽图按容器宽度等比缩小。
- 升级：`gops prj upgrade wist-field-stack 0.6.30-alpha`。旧的伪段会在几帧
  （`NETWORK_RETIRE_AFTER_COMPLETE_SNAPSHOTS`）后自动退役，不用手动清。

## [0.6.28-alpha] - 2026-12-05

**全视角排成一张正常的画布，不再是一条竖带。**

- `wist-field-web` **v0.7.8-alpha**：图谱内核升到 0.8.6 —— 域块与泳道都按列装箱。
  现场 5 个域的画布从 570×2500 变成 1620×858；泳道标题也不再重复写 CIDR。
- 升级：`gops prj upgrade wist-field-stack 0.6.28-alpha`。

## [0.6.27-alpha] - 2026-12-05

**运行指标页的公网出入行可以按流量大小遮挡了。**

- `wist-field-web` **v0.7.7-alpha**：主机页新增「公网流量」展示下限（全部 / <1 KiB·10 KiB·
  100 KiB·1 MiB/s 不显示），默认隐藏低于 1 KiB/s 的读数；被遮挡时控件旁写明「已隐藏 N 台」。
  只影响这一行，负载 / 内存 / 磁盘不受影响。
- 升级：`gops prj upgrade wist-field-stack 0.6.27-alpha`。

## [0.6.26-alpha] - 2026-12-05

**运行指标的主机卡多一行「公网 ↓入 / ↑出」。**

- `wist-field-api` **v0.8.4-alpha**：`/api/metrics` 主机侧新增公网出入速率（字节/秒，5 分钟窗口），
  由 agentd 的 `system_network_internet_{receive,transmit}_bytes_total` 计数器换算；
  口径只含「一端是公网」的流量，没跑流采集时为 `null`。
- `wist-field-web` **v0.7.6-alpha**：主机卡展示这两个读数；未采集不显示，不画成 0。
- 升级：`gops prj upgrade wist-field-stack 0.6.26-alpha`。

## [0.6.25-alpha] - 2026-12-05

**页面不再把「读不到」说成「没数据」；资产总览可按有无 agentd 过滤。**

- `wist-field-web` **v0.7.5-alpha**：概览 / 实时流 / 主机流量 / 软件页把「读取中」「读取失败」
  「查询成功但为空」分开显示；实时流新增按主机筛选（筛选条件可一键清除）。
- `wist-atlas-graph` **0.8.4**（随 web 一起进）：资产总览工具条可按「有没有 agentd」过滤主机。
- 升级：`gops prj upgrade wist-field-stack 0.6.25-alpha`。

## [0.6.24-alpha] - 2026-12-05

**退役主机不再出现在资产拓扑画布上。**

- `wist-atlas` **v0.9.2-alpha**：资产总览 / 多主机画布不再下发已退役（`stale_at`）的主机节点，
  `metadata.hostCount` 也只算现役；导出完整图与显式聚焦某台主机仍然保留。
  同一版把快照写入收成整帧事务、修掉时间窗倒挂导致 `/internal/atlas` 503 的问题。
- 升级：`gops prj upgrade wist-field-stack 0.6.24-alpha`。

## [0.6.23-alpha] - 2026-12-03

**资产拓扑按每台机自己的观测判定；新增「资产退役」页。**

- `wist-atlas` **v0.9.1-alpha**：主机状态改用每台机自己的最近观测判定。没装 agentd 的云资产
  不再显示「在线」，而是「无 Agent」；上报断了显示「静默 / 无心跳」；已退役显示「已退役」。
  新增主机生命周期过滤与人工退役接口（只允许退役 3 天内没有任何来源观测的主机）。
- `wist-atlas-web` **v0.1.5-alpha**：图谱内核升到 `0.8.3`，使用同一套状态口径。
- `wist-field-api` **v0.8.3-alpha**：新增人工退役代理，只放行 `POST /api/atlas/hosts/{id}/retire`，
  其余 atlas 路径仍只读。
- `wist-field-web` **v0.7.4-alpha**：新增「资产退役」页 —— 列出既没有 agent 上报、也不在云资产
  快照里的主机（3 天无任何来源刷新），可逐台退役；已退役单独列出，采集再次看到会自动复活。
  资产拓扑页在有候选时多一行入口，不挤压画布。
- 升级：`gops prj upgrade wist-field-stack 0.6.23-alpha`。

## [0.6.22-alpha] - 2026-12-01

**三个流量 / 指标页面说明文字收紧，首屏给数据腾空间。**

- `wist-field-web` **v0.7.3-alpha**：实时流量、主机流量、运行指标三页统一去掉重复的蓝色说明条
  和指标卡副说明，页头、卡片副标题、空态都压到一行；只有数字的指标条卡高 104 → 82。
- 升级：`gops prj upgrade wist-field-stack 0.6.22-alpha`。

## [0.6.21-alpha] - 2026-12-01

**网络资产页头部收行，拓扑画布更宽更好读。**

- `wist-field-web` **v0.7.2-alpha**：「网络资产」标题下的说明压成一行（云采集 / 端侧发现的
  规模与新鲜度），单独的「数据来源」条删掉，拓扑画布上方多出约 80px；主机块 112×88 → 160×76，
  主机名不再截断；主机上的公网 IP 改成带地球图标的玫瑰色胶囊。
- 依赖 `@dayu-sec/wist-atlas-graph` **v0.8.2**。
- 升级：`gops prj upgrade wist-field-stack 0.6.21-alpha`。

## [0.6.20-alpha] - 2026-12-01

**网络资产独立「拓扑」入口 + 资源图版式。**

- `wist-field-web` **v0.7.1-alpha**：网络资产新增「拓扑」tab（`#/network/topology`），
  VPC 选择器 + 全高画布；VPC 表「拓扑」按钮直接跳转并选中。VPC 图改为
  VPC 框 → 子网单列泳道 → 112×88 主机块，EIP 内联、空子网默认折叠、未归属主机进伪泳道；
  图随页面 60s 刷新。
- 依赖 `@dayu-sec/wist-atlas-graph` **v0.8.1**。
- 升级：`gops prj upgrade wist-field-stack 0.6.20-alpha`。

## [0.6.19-alpha] - 2026-12-01

**网络资产页新增 VPC 网络/设备图：VPC → 子网 → 主机 → 公网 IP。**

- `wist-atlas` **v0.9.0-alpha**：新增 `GET /api/topology/network-domain/{id}`，
  输出 VPC / 子网 / 主机 / EIP 节点与归属边；网段节点补 `networkDomainId`。
  只画现役对象；未绑定 EIP 不上图（无 VPC 归属，仍由 `/api/elastic-ips` 负责）。
- `wist-field-web` **v0.7.0-alpha**：网络资产页 VPC 表每行多一个「拓扑」按钮，
  展开画 VPC 框 → 子网框 → 主机卡 → EIP 引脚；单击选中、双击主机进进程/服务视图、
  点子网标题进网段视图。依赖 `@dayu-sec/wist-atlas-graph` v0.8.0（`./network-domain`
  子入口，不把 cytoscape 带进主包）。
- 升级：`gops prj upgrade wist-field-stack 0.6.19-alpha`。

## [0.6.18-alpha] - 2026-11-30

**流量页筛选与「点行复制」上线，排除 IP / 字节筛选真正生效。**

- `wist-evidence` **v0.6.0-alpha**：`GET /internal/flows` 支持 `exclude`（排除地址）与
  `bytes_gt`（字节下限，严格大于）。此前参数发了但服务端不识别，页面上表现为
  「排除 IP 填了没效果」。
- `wist-field-web` **v0.6.0-alpha**：流量记录点任意一行复制该行完整 JSON（带轻提示）；
  实时流量页新增协议（TCP / UDP / ICMP）、方向（入站 / 外发）、字节（>256 B / >1024 B）
  筛选；排除 IP 只发完整地址，输入中不再触发 400；筛选/刷新的并发响应不再互相覆盖。
- `wist-field-api` **v0.8.2-alpha**：OpenAPI 文档补上这两个查询参数（行为不变）。
- 升级：`gops prj upgrade wist-field-stack 0.6.18-alpha`。

## [0.6.17-alpha] - 2026-11-30

**成本库口令改为部署生成（`gops sys localize`），不再有开发默认值。**

- `COST_PG_PASSWORD` 从 `sys/setting/vars.yml` 移除：口令没有产品默认值（默认值等于没有）。
  `gops sys localize` 的 `sys/scripts/init-stack.sh` 首次运行生成 32 位 hex 的
  `SEC_COST_PG_PASSWORD` 写进 `.wist/sec-value.yml`（0640、幂等，升级不换）。
- `sys-prj.yml` 新增 `secrets:` 声明（`file: .wist/sec-value.yml`、`mode: "0640"`），
  `expose.run` 只注入这一个键 —— `cost-pg` / `cost` 镜像里没有 shell，没法自己解析 YAML。
- compose 里 `POSTGRES_PASSWORD` 与 `WIST_COST_DATABASE_URL` 改用 `${SEC_COST_PG_PASSWORD}`。
- `cost-pg` **不映射宿主端口**（新门禁钉住）：成本库只在 compose 网络内可达。
- 密钥文件缺失时 `init-stack.sh` 会建空壳（客户证据库地址仍要 `add-customer.sh` 补）：
  声明了 `secrets.file` 之后，缺文件 `gops run start` 会直接拒启。
- 升级：`gops prj upgrade wist-field-stack 0.6.17-alpha`。
  **若成本库已用旧口令初始化过**，新生成的口令连不上旧库 —— 二选一：删掉 `cost-pg-data` 卷重来，
  或把 `.wist/sec-value.yml` 的 `SEC_COST_PG_PASSWORD` 改回库里那个值。


## [0.6.16-alpha] - 2026-11-30

**新增成本入账服务 `wist-cost`：数据面投递的账单分片 → 成本库（一库多客户）。**

- 新服务 `cost`（`wist-cost serve`）：收 ` CBILL: ` 分片，按 `batch_id` 收齐、sha256 /
  行数 / `total_rows` / `range` 四条全过才入账；同一范围重采按**内容**去重（变了才换版本），
  且旧批次不能覆盖新数据。宿主端口 `${COST_BIND_IP}:${COST_HOST_PORT}`（默认 `6803`）。
- 新服务 `cost-pg`（命名卷 `cost-pg-data`）+ 一次性 `cost-migrate`（必须在 `serve` 前跑完）。
  **成本库不跟客户 PG 走**：客户库是每客户一对、生命周期不同；成本是按 `tenant_id` 分区的事实表。
- 新变量：`COST_REGISTRY` / `COST_IMAGE_TAG` / `COST_BIND_IP` / `COST_HOST_PORT` /
  `COST_PG_DB` / `COST_PG_USER` / `COST_PG_PASSWORD` / `COST_SPOOL_DIR`。
- `init-stack.sh` 预建分片暂存目录（`COST_SPOOL_DIR`，默认 `./data/cost-spool`）：
  镜像里没有 `/var/lib/wist-cost`，命名卷首次挂载会归 root，容器（10001）写不进就起不来。
- 示例 sink：`examples/warp-parse/topology/sinks/business.d/cost_uplink.toml`
  （`fmt = ndjson`、`batch_size = 1`、`drop_when_error = false`）。
- 新门禁 `dev/tests/cost-service.test.sh`：单实例、migrate 先行、spool 不是命名卷、变量三处一致。
- 升级：`gops prj upgrade wist-field-stack 0.6.16-alpha`；首启自动建表。
  数据面那边要把 ` CBILL: ` 的 sink 指到 `http://<本栈>:6803/internal/cost`。


## [0.6.15-alpha] - 2026-11-29

**跟 atlas 0.8.0 / field-web 0.5.0：主机软件资产上线。只改两个镜像 tag。**

- `ATLAS_IMAGE_TAG` → `v0.8.0-alpha`：接收 DSNAP 的 `governed_software[]`，落 `software_instance`，
  新增 `/api/hosts/{id}/software`、`/api/software`、`/api/software/hosts` 三个只读接口。
- `FIELD_WEB_IMAGE_TAG` → `v0.5.0-alpha`：新增「软件资产」页（按主机 / 按软件两个视图）。
- 升级：`gops prj upgrade wist-field-stack 0.6.15-alpha`（只重建 atlas 与 field-web）。
- 注意：数据面需要把 DSNAP 投到 atlas（站点 infra 的 `host_dsnap` sink）；
  软件信息依赖 **agentd ≥ 0.47.0-alpha** 上报，旧 agentd 下页面只是空列表，不报错。

## [0.6.14-alpha] - 2026-11-29

**跟 field-web 0.4.1：实时流量页样式重排。只改一个镜像 tag。**

- `FIELD_WEB_IMAGE_TAG` → `v0.4.1-alpha`：顶部改为 4 个指标卡，时间窗与自动刷新
  改成同排的下拉 + 按钮。数据与接口不变。
- 升级：`gops prj upgrade wist-field-stack 0.6.14-alpha`（只重建 field-web）。

## [0.6.13-alpha] - 2026-11-29

**跟 field-web 0.4.0：新增「实时流量」页。只改一个镜像 tag。**

- `FIELD_WEB_IMAGE_TAG` → `v0.4.0-alpha`：新增导航「实时流量」，不做条件筛选、
  按窗口起点倒序展示最近 15 分钟 / 1 小时 / 6 小时 / 24 小时的五元组记录，
  每 10 秒自动刷新；顶部显示记录数、主机数、最新一条时间。
  数据来自 `/api/flows`（与「主机流量」页同一接口）。
- 升级：`gops prj upgrade wist-field-stack 0.6.13-alpha`（或 `gops sys localize` → `gops run start`，
  只重建 field-web）。

## [0.6.12-alpha] - 2026-11-29

**数据面接入页补「主机流量」；探活结果补「流量读取」。只改两个镜像 tag。**

- `FIELD_API_IMAGE_TAG` → `v0.8.1-alpha`：`GET /api/integration` 增加 `flows` 段
  （`/internal/flows` 写地址、两字段 `cust_id`/`body`、4096 条 / 4 MiB 上限、
  建议批量、复用证据连接器的 id）；`GET /api/health` 的 `interfaces` 增加
  `flows_read`（真读一次 `/internal/flows?limit=1`）。
- `FIELD_WEB_IMAGE_TAG` → `v0.3.1-alpha`：数据面接入从 3 条通道变 4 条
  （新增「主机流量」tab，带可复制的 sink 片段）；探活结果多一行「流量读取」。
- 升级：`gops sys localize` → `gops run start`（重建 field-api / field-web）。
  两个镜像的 TCR 同步本次 CI 已成功（也可用 `warp-hub-ctrl` 复核 digest）。

## [0.6.11-alpha] - 2026-11-28

**主机流量可查了：`EVIDENCE_IMAGE_TAG` → v0.5.0-alpha、`FIELD_API_IMAGE_TAG` → v0.8.0-alpha、
`FIELD_WEB_IMAGE_TAG` → v0.3.0-alpha。三个镜像一起抬。**

- **wist-evidence 0.5.0**：新增只读查询 `GET /internal/flows`、`GET /internal/flows/peers`——
  租户闸 + scope `evidence:read` / `evidence:admin`，时间窗缺省 1 小时、最长 31 天；
  0004 迁移补 `(tenant_id, window_start)` 索引（不带 `host_id` 的查询不再扫分区到尾）。
- **wist-field-api 0.8.0**：新增 `/api/flows`、`/api/flows/peers`（客户闸与 `/api/evidence` 同一套），
  `/api/evidence/openapi.json` 一并补上，「接口可用性 → 证据读取 API」能看到这两个接口。
- **wist-field-web 0.3.0**：新导航「主机流量」——按主机 / 对端 / 方向 / 协议 / 时间窗查窗口记录，
  「谁连过这个地址」按对端 IP 反查；行里带网卡与 ICMP type/code，
  页面写明「只采一端公网，持续零记录 ≠ 采集故障」。
- **修一处源头漂移**：`EVIDENCE_IMAGE_TAG` 在 `sys/setting/vars.yml` 早已是 v0.4.0，
  但 `sys/merged_vars.yml` / `.env.example` 还停在 v0.3.3——0.6.10 只改了源头、忘了重跑
  `gops sys resolve`，而 drift 测试只比“生成物之间”，两边一起落后就查不出来。
  本次同步两者，并给 `dev/tests/env-example-drift.test.sh` 加了③：
  **`vars.yml` 必须已并入 `merged_vars.yml`**（反向验证过：把源头改回去会红）。
- 升级：`gops sys localize` → `gops run start`（重建 evidence / field-api / field-web）。
  站点若要拿流量数据，还要在 infra 仓给 `agent-flows` 分组加 field sink（种子不带）。

## [0.6.10-alpha] - 2026-11-28

**`EVIDENCE_IMAGE_TAG` → `v0.4.0-alpha`（主机流记录的落点）。只改镜像 tag。**

- evidence 0.4.0 新增 `flow_window`（按天分区）与写端点 `POST /internal/flows`：
  主机流记录按 `{cust_id, body}` 数组投递，11 段业务键幂等 upsert。
  旧接口（`/internal/evidence` 等）行为不变，本栈无需改配置。
- **数据面到 field 的投递归站点 infra 仓**：网关栈种子不带 field sink（门禁
  `sinks-no-field-delivery.test.sh`）；站点在 `agent-flows` 分组加
  `connect = "wist-field-evidence"` + 覆盖 `endpoint` 到 `/internal/flows` 即可。
- 升级：`gops sys localize` → `gops run start`（只重建 evidence 容器）。

## 0.6.9-alpha · 2026-11-27

**客户清单缺失不再静默生成空栈；旧证据对象布局可检测/迁移；新增 BFF 的 Python 调用示例。**

现场事故：`configs/cells/cells.json` 丢失后，`gops sys localize` 按空清单重渲，
`wist-evidence` 因没有 `[[storage.cell]]` 启动失败，`gops run start` 只报
「evidence is unhealthy」。同时旧布局（`<数据根>/<cust>/objects`）的历史正文
在新挂载下读不到（列表有、打开正文 502）。

- **localize 前置校验**：`cells.json` 缺失 / 顶层不是数组 / 缺 `cust_id` / 为空时，
  `init-field-config.sh` 直接失败，并提示 `add-customer.sh` 与
  `--atlas-tenant-id <原 UUID>`（已有拓扑库时不要生成新租户）。空清单不再
  生成一个起不来的 evidence / atlas 配置。
- **首次引导**：还没有客户时先 `gops sys localize --no-flow` 生成 `.env`，
  再跑 `add-customer.sh`；README 的 gops 快速开始已按这个顺序写。
  `add-customer.sh --remove` 移除最后一个客户时会提示清单已空。
- **旧对象布局迁移**：新增 `sys/scripts/migrate-legacy-objects.sh`
  （默认 dry-run；`--apply` 执行；`--force` 重扫；只补不覆盖、不删旧目录、
  成功后写 `.migrated-to-new-layout`）。`init-field-config.sh` 会检测旧布局并在
  stderr 提醒，不再让旧证据静默 502。
- **路径口径修正**：证据正文宿主位置统一为
  `<FIELD_DATA_ROOT>/objects/<cust>/objects`（容器内 `/data-customers/<cust>/objects`），
  同步 README / `.env.example` / `docs/multi-customer.md`。
- **Python 示例**：新增 `examples/field-api/`，覆盖令牌体检、会话与客户选择、
  健康探活、证据列表 / 详情 / 正文 / 预签名、运行指标、接入信息、atlas 代理、
  证据写入。本地栈零参数（自动信任本栈 web CA、自动领 5 分钟 dev 令牌、
  单客户自动选）；跨环境显式给 `WIST_FIELD_URL` / `WIST_FIELD_TOKEN`。
  `--insecure` 仅在找不到 `identity/web/public/web-ca.crt.pem` 时需要。
- **回归**：`add-customer.test.sh` 新增「无客户清单必须失败」；新增
  `legacy-objects.test.sh`（检测 / dry-run / apply / 幂等 / 不覆盖 / 标记 /
  `--force` / 清单缺失）。

不改组件镜像 tag，不改环境变量键；升级后 `gops sys localize` 会自动重渲配置。

## 0.6.8-alpha · 2026-11-25

**`FIELD_WEB_IMAGE_TAG` → `v0.2.16-alpha`：网络资产页区分「云采集」与「端侧发现」。**

同一页里混着两类数据：云账号采集的 VPC / 子网，和端侧 agent 上报的地址段（`/32`、docker 网桥、
观测网段）。以前它们被一起计入 VPC / 子网，数值对不上云上真实资源。

- 判据只认 `cloudAccount` / `externalRef`：云侧的行一定有云上 ID（`VpcId` / `SubnetId`），
  端侧发现两者都为空。`cloudInstanceId` 端侧也会带（agentd 从元数据服务读的），**不能**当判据。
- VPC / 子网统计只数云侧；atlas 自动创建的 `default` 兜底域与观测网段折叠到「端侧发现」，
  不再冒充 VPC / 子网。
- 顶部新增「数据来源」条：云侧最近观测 / 端侧最近上报；云资产还没进来时直接写
  「wist-harvest 未写入 atlas」，不用再去猜是页面坏了还是链路没通。

只换页面镜像，不改配置项与环境变量。数据面与 atlas 的前提是云资产已入库
（`ingest_job.source_kind = externalsync`），否则页面正确显示「未写入」。

## 0.6.7-alpha · 2026-11-25

**`ATLAS_IMAGE_TAG` → `v0.7.3-alpha`：多网卡主机的快照不再被 503 拒绝；job 失败不再伪装成 accepted。**

现场表现：Atlas 卡片一直「无数据 / 未接入」，`ingest_job` 却一直在长；网关每 5 分钟一帧、
每帧重试全部 503。

- `host_net_assoc` 的收口从「每写一条关联就关掉该主机其它所有敞开关联」改成
  「一帧结束按本帧上报集合收口」：多网卡主机（eth0 + 多张 docker 网桥）不再写出
  `valid_to == valid_from` 的零长度区间，整帧不再被 `host_net_assoc_check` 拒绝；
- `ingest_job` 改为 `pending → accepted / failed`：物化失败落 `failed` + 错误原因；
  `/internal/atlas/stats` 只数 `accepted`，失败帧留证据但不冒充「数据进来了」。

只换镜像 tag，不改配置项与环境变量；升级后下一帧（≤ 5 分钟）即可恢复。

## 0.6.6-alpha · 2026-11-15

**`EVIDENCE_IMAGE_TAG` → `v0.3.3-alpha`：证据页「没有匹配的证据」修复。**

自检探针（5 分钟一条）与真证据同在一个租户里，以前会把最新一页顶满：概览页报「累计 986 条」、
证据页却空。新版把探针从**统计与列表**里排掉（查询层排除，不占页面名额），并把探针清理
改成从最旧端持续翻页（旧逻辑永远删不到 24 小时保留期边界，行数只增不减）。
只换镜像，不改配置项；升级后第一次探针清理（≤ 1 小时）会清掉积压的 `_probe` 行。

## 0.6.5-alpha · 2026-11-15

**`FIELD_WEB_IMAGE_TAG` → `v0.2.15-alpha`：把概览页「最后一次」的文案改准。**

「未收到过」会把「这一路没给计数」和「真的没数据」混在一起；指标那一路只看得到自己租户的
序列（站点客户号与数据面的 `tenant_id` 没对上时就看不到）。现在分开写：`—` / `未提供` /
`未收到过` / `1 小时内无样本`。只换页面镜像，不改配置项。

## 0.6.4-alpha · 2026-11-15

**四个组件跟版：概览页「数据进来没有」改成实时面板。**

- `EVIDENCE_IMAGE_TAG` → `v0.3.2-alpha`、`ATLAS_IMAGE_TAG` → `v0.7.2-alpha`：两个服务各加一个
  按租户的**进程内计数器**（累计写入条数 + 最后一次写入时间，O(1)），`window_seconds=0`
  只看累计、不做 count —— 看板 3 秒轮询不再扫表。
- `FIELD_API_IMAGE_TAG` → `v0.7.7-alpha`：`/api/ingest/stats` 每条通道多一个 `total`（累计量），
  Atlas 那一路单位改成「条」；同时移除折线用的两个历史接口。
- `FIELD_WEB_IMAGE_TAG` → `v0.2.14-alpha`：概览页一路一张卡（累计条数 + 最后一次），
  条 = 新鲜度、标签 = 稳定 / 滞后 / 无数据，3 秒刷新；主机卡的 sparkline 删掉。

升级只看镜像 tag，不涉及配置项与环境变量；`window_seconds=0` 对旧服务也安全
（旧版忽略该参数，页面显示「—」+ 原因，不会报错）。

## 0.6.3-alpha · 2026-11-15

**`FIELD_WEB_IMAGE_TAG` → `v0.2.13-alpha`：左下角显示三层版本。**

现场排查最费时间的一步是「页面 / BFF / 站点栈到底跑的是哪一组」——以前只能进容器
`docker inspect`。现在页脚三行直接给出：页面版本（构建时注入）、`wist-field-api`（BFF 自报
`/api/health.version`）、站点栈（`/api/health.stack_version`）。拿不到就显示「—」。

只换镜像，不改配置项；`WIST_FIELD_STACK_VERSION` 还是由编排注入（值取自站点
`version.txt`，与发布包版本号不是一回事）。

## 0.6.2-alpha · 2026-11-15

**四个组件跟版：「数据有没有进来、进来多少」这条链。**

| 变量 | 从 | 到 | 为了什么 |
|---|---|---|---|
| `FIELD_API_IMAGE_TAG` | `v0.7.5-alpha` | `v0.7.6-alpha` | 新增 `GET /api/ingest/stats`（三通道接收量汇总） |
| `EVIDENCE_IMAGE_TAG` | `v0.3.0-alpha` | `v0.3.1-alpha` | 新增 `GET /internal/evidence/stats`（窗口内落库条数） |
| `ATLAS_IMAGE_TAG` | `v0.7.0-alpha` | `v0.7.1-alpha` | 新增 `GET /internal/atlas/stats`（窗口内投递批次） |
| `FIELD_WEB_IMAGE_TAG` | `v0.2.11-alpha` | `v0.2.12-alpha` | 概览页新增「数据进来没有」 |

解决的是现场那个容易误判的场景：四个域的**探活全绿**，但上游一直没发数据，页面上看不出区别。
升完这组之后，概览页会直接给出「三条通道 ▸ 窗口内收到多少 ▸ 最后一次」；
证据 / Atlas 是事件型通道，没数据是常态，所以绿点只给「刚刚真的收到过」。

只换镜像，不改任何配置项；四个端点都是新增，老页面/老调用方不受影响。

## 0.6.1-alpha · 2026-11-15

**`FIELD_API_IMAGE_TAG` → `v0.7.5-alpha`：修「中间件读数拿不到」。**

现场症状：中间件页显示「后端 `/api/metrics/middleware` 没响应」，而存储与指标统计都正常。
直接在宿主上验就是**版本对不上**：

```
/api/health                401   ← 路由存在（需鉴权）
/api/metrics               401   ← 路由存在
/api/metrics/middleware    404   ← 路由不存在
```

`GET /api/metrics/middleware` 是 `wist-field-api` **0.7.5** 新增的（页面 0.2.11 已经在用），
而本栈还钉在 `0.7.4`：页面、镜像、栈三者版本错配。不是采集或存储坏了。

> 注意页面那句提示（“先看下面的指标统计里存储是否正常”）在 404 下是误导的 —— 它把
> 「契约不在」说成了「存储可能坏了」。后续会让页面按状态码区分（404 = 版本不匹配）。

另外把上一个未发布提交一并带上：**全栈版本传给 BFF**（与 center-stack / gateway-stack 同口径）。
compose 把栈根 `version.txt` **只读挂**进 `field-api`（`./version.txt:/config/stack-version.txt:ro`），
并设 `WIST_FIELD_STACK_VERSION_FILE`；BFF 的 `/api/health.stack_version` 运行期读文件回显 ——
页面左下角能直接看到「`wist-field-web` / `wist-field-api` / `wist-field-stack` 各跑哪一版」。
（这也正是本版依赖 field-api ≥ 0.7.5 的原因之一。）

## 0.6.0-alpha · 2026-11-13

**移除 `harvest`：云资产采集不属于计算区。**

field-stack 里原来有一个 `wist-harvest`（0.5.5 引入的「可选服务」），但它在本栈没有位置：

- **打不上客户身份**：采集器不感知客户，`cust_id` 靠发送通道的全局 tag（gwlinkd 写的
  `WP_GLOBAL_TAGS`）在入库时打上。本栈既没有 gwlinkd 也没有 wparse，投给外部数据面时
  「这是哪个客户的资产」没人能回答；而本栈是**一栈多客户**（`configs/cells/`）。
- **开关只能部署期定**：本栈没有中心网关，`HARVEST_ENABLED` 是 `values/` 里的值 ——
  这正是网关栈已经用「页面 → `harvest_setting` → 采集器轮询」替掉的旧做法。
- **凭据位置不对**：云账号凭据属于具体客户现场（`.wist/sec-value.yml`），放进计算区
  等于一个区域共享一套云凭据，多客户下不成立。

采集留在**网关栈**（那里有客户的云凭据 + 租户绑定 + 中心开关）；本栈只消费已经入库的资产。

删除面：compose 的 `harvest` 服务、全部 `HARVEST_*` 变量（`vars.yml` / `merged_vars.yml` /
`.env.example`）、`sys/configs/harvest/*.tpl`、`operators.gxl` 的 ④b/④c 两步、
`init-field-config.sh` 的厂商映射与渲染值、`init-stack.sh` 的 spool/state 备料、
`dev/tests/harvest-config.test.sh`，以及 README 的「云资产采集」整节。

升级影响：

- 本栈**从未有站点把 `HARVEST_ENABLED` 置 true**（默认 false，且没有任何站点值打开它），
  所以运行行为无变化。
- `gops sys localize` 不再渲染 `configs/harvest/`；旧的 `configs/harvest/` 与 `harvest-run/`
  留在盘上不影响运行，可手工删（`.gitignore` 仍忽略 `harvest-run/`）。
- 现场 `values/*/sys_value.yml` 里若还写着 `HARVEST_*`，会被忽略（不再有对应变量）。

## 0.5.9-alpha · 2026-11-13

**采集器跟进 `wist-harvest 0.5.0`：线上记录改用 `DSNAP:` 信封。**

- `HARVEST_IMAGE_TAG`：`v0.4.0-alpha` → `v0.5.0-alpha`。
- 帧信封不再是采集器专用的 `CLOUDINV:`，而是与 `wist-agentd` 一致的
  `{schema,agent,ts,seq} DSNAP: <正文>`，`schema` = `atlas.in.inventory.v1`（atlas 的既定契约键）。
- 本栈只是发送方：`HARVEST_SINK_ENDPOINT` 指向的数据面用现成的 dsnap 规则接住，
  **不需要为采集器加任何 WPL / OML / sink 分组**。

升级影响：**wire 不兼容**。采集器不早于数据面升级：新采集器发 `DSNAP:` 帧在旧数据面上能工作
（`schema` 原样透传），旧采集器发 `CLOUDINV:` 帧在新数据面上会落 `miss.dat`。

## 0.5.8-alpha · 2026-11-13

**数据面入口统一：`HARVEST_SINK_ENDPOINT` 指向 `warp-parse` 的 `tcp_1`（默认 9000），不再是采集专用端口。**

网关栈 `0.14.1-alpha` 删掉了 `harvest_1` source（原容器内 9001）：采集与 agentd 上送共用一个入口，
靠 WPL 的 `CLOUDINV:` 标记区分。本栈只是把配置里的地址写对：

- `HARVEST_SINK_ENDPOINT` 的示例 / 注释 / 错误提示 / README 全部改成「统一入口（默认 9000）」。
- 渲染产物 `configs/harvest/harvest.toml` 的 `[sink] endpoint` 本来就从变量取，无须改模版逻辑。

升级影响：只有仍在用 9001 的现场需要把 `HARVEST_SINK_ENDPOINT` 改成对应数据面的 9000，
然后 `gops sys localize && gops run start`。不启用采集的现场无变化。

## 0.5.7-alpha · 2026-11-13

**`harvest` 常驻，开关只靠 `HARVEST_ENABLED`；采集器不再感知客户 / 租户。**

去掉了 `profiles: ["harvest"]`：装完就在跑，开不开由一个变量决定（本栈没有中心网关，
开关没法交给页面）。同时跟进 `wist-harvest 0.4.0`：

- `HARVEST_IMAGE_TAG`：`v0.3.0-alpha` → `v0.4.0-alpha`。
- **`HARVEST_TENANT_ID` 变量删除**：一个数据面只服务一个客户，客户身份由发送通道
  在入库时打上（wparse 全局 tag `tenant_id`，来自 gwlinkd 写的 `WIST_TENANT_ID`），
  采集配置里不再出现 `tenant_id`。历史站点如果还在 `values/` 里写它，现在会被忽略。
- **`COMPOSE_PROFILES` 变量删除**：本栈已经没有可选服务，留着只会让人以为还要配。
- `harvest.toml` 新增 `[service] enabled`（本地硬开关）：`false` = 常驻但不调度，
  healthcheck 只探活 + 检查 spool/state；数据源渲染成「只有注释」。
- 启用的判据仍是**两个条件都齐**：`HARVEST_ENABLED=true` + `HARVEST_SINK_ENDPOINT` 非空。

升级影响：**常驻但默认不采** —— `HARVEST_ENABLED` 默认 `false`，数据源不渲染，行为与
0.5.6 一致。要采集就把它置 `true` 后跑 `gops sys localize && gops run start`。
新增的容器（以前没开 profile 就没有）会随 `gops run start` 一起起来，常驻但不调度。

## 0.5.6-alpha · 2026-11-13

**PG 从浮动 `16` 钉到 `16.16`。**

`postgres:16` 是浮动 tag：上游一重建，mirror 上的 manifest 就变，`gops run download` 会去拉
一整套新层（现场表现为不动的 `0B`，因为 blob 还得经 mirror 回源）。PG 的小版本升级也不该
在 `gops run start` 时静默发生 —— 库一换版本，`/var/lib/postgresql/data` 的兼容性就不再是
“没改任何东西”。

- `PG_IMAGE_TAG`：`16` → `16.16`（`16` 与 `16.16` 当前指向同一个 arm64 manifest，
  所以已部署现场**不需要重新下任何层**）。
- `.env.example` 同步；`env-example-drift` 用例仍绿。

升级影响：无。除非现场自己在 `.env` 里把 `PG_IMAGE_TAG` 写回 `16`，否则行为不变。

## 0.5.5-alpha · 2026-11-13

**组件跟进：`ATLAS_IMAGE_TAG` → `v0.7.0-alpha`、`FIELD_WEB_IMAGE_TAG` → `v0.2.11-alpha`、
`HARVEST_IMAGE_TAG` → `v0.1.1-alpha`。**

atlas 0.7.0 带来云资产进目录（EIP / VPC / 子网三个读接口）、退役只信账号级完整快照、
主机节点标出 agentd；field-web 0.2.11 把「网络资产」页改成 tab（VPC / 子网 / 公网 IP /
闲置地址，走路由可分享）并升到图谱内核 0.7.0（班段收窄、长按悬浮详情卡、按宽高比排版、
下钻历史路径）。三个 tag 都在栈里换好，没有新增服务、没有变量改名 ——
不启用 harvest 的现场行为与 0.5.4 一致。

**宿主端口默认值改了**：证据写 `18800 → 6800`、资产写 `18801 → 6801`、指标 `18428 → 6802`
（`sys/setting/vars.yml`）。`.env.example` 与 README 一并同步，`env-example-drift` 用例
从 0.5.4 的红转绿。已部署站点自己写的 `.env` 优先生效，不受影响；新部署 / 照
`.env.example` 初始化时要按新端口配数据面。

**接入 `wist-harvest`（云资产采集）—— 可选服务，默认不启。**

一个现场多了三种云之后，「资产从哪来」不能再靠人填表。这个版本把采集器放进本栈，
但**不改变任何既有行为**：不配变量就不启动、不渲染数据源。

- 新增 `harvest` 服务（`profiles: ["harvest"]`），**没有任何宿主端口**：它只出网到云 API、
  出站把快照帧发给数据面的 warp-parse（`harvest_1` source）。
- 配置进 `sys/configs/harvest/`（与其他组件同一套）：`harvest.toml.tpl` 与
  `sources.d/source.toml.tpl` 由 `gx run localize` 渲染；渲染值由
  `sys/scripts/init-field-config.sh` ⑥ 备料（含厂商 → 凭据键名的映射）。
- 启用判据是**两个变量都齐**（`HARVEST_TENANT_ID` + `HARVEST_SINK_ENDPOINT`）：
  缺一个就渲染成「只有注释的 TOML」——它仍是合法文件但**不是可用数据源**，
  于是硬起容器会当场 `source_config` FAIL，而不是拿空租户去云上采一遍。
  另需 `COMPOSE_PROFILES=harvest` 才真的启动（不一致时 localize 会打 note）。
- 凭据只从 `.wist/sec-value.yml` 读（`{ file = ..., field = "SEC_..." }`），
  **不进 compose 环境变量**（写进去等于在 `docker inspect` 里裸奔）。
- 两家云：腾讯云（凭据 `secret_id`/`secret_key`；支持账单）与 AWS
  （`access_key_id`/`secret_access_key`[/`session_token`]，`[vendor_options].partition`；
  **账单未实现，因此不渲染 `[cost]`**）。
- 新增 `dev/tests/harvest-config.test.sh`（38 条）：启用判据、厂商映射、地域字面量、
  模板占位符覆盖、compose 接线；并用真实 `gx.tpl` 渲染 + `tomllib` 解析验证产物。

升级影响：无（不配新变量时行为与 0.5.4 完全一致）。

## 0.5.4-alpha · 2026-11-12

**重做 0.5.3 的修法**（0.5.3 已在部分环境上撤回，见下）。

问题相同：`evidence` 原来挂的是**整个数据根**（`${FIELD_DATA_ROOT}:/data-customers`），
而客户的 PG 数据（`<数据根>/<cust>/pg`、`pg-atlas`）就在它下面。后果：

- `gops sys perms --apply` 把它们当成 evidence 的写目录，chown 成 `0:10001` + 组可写；
  PostgreSQL（uid 999）读不到自己的文件、也拒绝组可写的建库目录 → atlas 无限重启；
- 客户索引库暴露在 evidence 的写权限里，隔离本来就是假的。

0.5.3 的做法是「在 `configs/cells/compose.yml` 里给 `evidence` 追加每客户挂载」。
**这个做法在老版 compose 上不成立**：Ubuntu 打包的 compose 2.40 会报
`services.evidence conflicts with imported resource`（`include` 不允许补充已定义的服务），
`localize` 直接失败、升级事务回滚。

0.5.4 改成不依赖 `include` 合并能力：

- **对象目录挪到 `<数据根>/objects/<cust>`**（原来是 `<数据根>/<cust>/objects`），
  `evidence` 只挂这个子树：`${FIELD_DATA_ROOT}/objects:/data-customers`；
- 客户的 PG 数据仍在 `<数据根>/<cust>/{pg,pg-atlas}`，但**不再落在任何** evidence 的挂载里，
  perms 不会碰它（PG 服务以 root 运行，gops 也明确跳过它们的 bind 挂载）；
- `add-customer.sh` 按新布局建目录；`--purge-data` 连对象目录一起删（仍带末段校验）；
- 回归：主 compose 必须把对象子树挂给 evidence，且不得出现递归挂数据根的挂载行；
  客户的对象目录必须落在 `<数据根>/objects/<cust>`。

升级影响：先在宿主上把已有的 `<数据根>/<cust>/objects/<cust>` 挪到
`<数据根>/objects/<cust>`（只改目录位置，`cells.json` 不用改），再
`gops sys localize && gops run start`。

## 0.5.3-alpha · 2026-11-12（已撤回）

修法在 compose < 2.4x（如 Ubuntu 打包的 2.40）上会让 `docker compose config` 直接失败：
`services.evidence conflicts with imported resource`。**不要用这一版**，用 0.5.4。

## 0.5.2-alpha · 2026-11-12

**清掉默认库遗留的两个死旋钮**（只动栈，不动镜像）。

- 删 `EVIDENCE_TENANT`（默认值 `c-001`）：它只服务「没有客户集合时查谁」那个兜底，
  而现在客户集合就是已登记的 cell（至少一个，否则 evidence 起不来），所以它永远走不到。
  留着反而会在 `allowed_tenants` 空的时候造成一个“看起来能跑”的站点。
  连带：`[evidence] default_tenant` 不再渲染；`.env.example` / `vars.yml` / merged_vars
  同步删除（drift 用例绿）。
- 删 `.wist/sec-value.yml` 里的 `SEC_EVIDENCE_DB_URL`（默认库的 DSN，已无引用方）。
- 删两个旧命名卷 `wist-field-stack_{evidence,atlas}-pgdata`（默认库的数据，容器已在 0.5.1 移除）。
- README 的「多客户（切换式）」整节改写为「并行登记」，绑定契约改成
  `客户 ID == cells.json 的 cust_id == 数据目录名 == 数据面 payload 的 cust_id`。

## 0.5.1-alpha · 2026-11-12

**修 0.5.0 没拆干净的两处默认库依赖**（`wist-atlas` → `v0.5.1-alpha`）。

0.5.0 上线后 atlas 容器一直在重启：`serve` 虽然已经要求客户清单，但启动路径上
**先连了一个默认库**（`DATABASE_URL` 已从栈里删掉 → 它去连 `localhost:5432`）。
同一个缺口还在写探针上：探针打的是那个默认库，`/healthz` 会报绿的而实际什么都没落库。

- atlas 0.5.1：`serve` 不再连任何默认库（真正的库全来自客户清单）；
  写探针改成**每个客户各一份**，全成功才记成功。
- 栈这边只改一个镜像 tag；证据 / BFF 不变，配置不用重渲染（但还是跟着 localize 走一遍）。

## 0.5.0-alpha · 2026-11-11

**资产拓扑也按客户分开**（与证据同一个客户清单，`wist-atlas` 0.4.x 的多客户能力）。

- `add-customer.sh <cust>` 现在一次登记**两套库**：证据库 `pg-<cust>` + 拓扑库
  `pg-<cust>-atlas`（数据目录 `<数据根>/<cust>/pg` 与 `<数据根>/<cust>/pg-atlas`）。
- 拓扑租户 UUID **在登记时生成一次并固化**进 `configs/cells/cells.json`
  （`atlas_tenant_id`），之后**永不重算**；要沿用现场已有的 UUID 用
  `--atlas-tenant-id <uuid>`（从 `select tenant_id from tenant` 取）。
- 新渲染产物 `configs/atlas/cells.json`：`cust_id → {tenant_id, host, database, user}`，
  **不含口令**（口令由 compose 注入 `WIST_ATLAS_PG_PASSWORD`），所以它可以跟着
  `configs/` 备份；atlas 启动时把它幂等地播种进各库的 `tenant` 表。
- compose：`atlas` 服务新增 `WIST_ATLAS_CELLS_FILE` / `WIST_ATLAS_PG_PASSWORD` 与
  只读挂载 `./configs/atlas`。**没有清单 / 清单为空 = 单库老行为**。
- 版本：`ATLAS_IMAGE_TAG` → `v0.4.1-alpha`，`FIELD_API_IMAGE_TAG` → `v0.7.3-alpha`，
  `FIELD_WEB_IMAGE_TAG` → `v0.2.9-alpha`。
- **注销客户**：`add-customer.sh --remove <cust_id> [--purge-data]` —— 从清单 / compose 片段 /
  密钥文件移除登记；`--purge-data` 才删容器与数据目录（不可逆）。
- **资产拓扑页现在能正常显示当前客户的拓扑**：`wist-field-api` 0.7.3 用与证据同一套选客户，
  校验后把 `tenant=` 注入给 atlas；`wist-field-web` 0.2.9 让画布组件带上当前客户。
  多客户站点不再 501（单客户站点行为不变）。

### 结构收敛（客户清单只有一个产生点）

- **compose 片段的生成搬进 localize**：`configs/cells/compose.yml` 现在由
  `sys/scripts/init-field-config.sh` 从 `configs/cells/cells.json` 全量生成（与 evidence /
  atlas / BFF 的客户清单**同一个产生点**）。`add-customer.sh` 退化为「只改清单 + 提醒跑
  localize」，不再顺手写编排 —— 以前「加了客户但没跑脚本」的现场会留下两份不一致。
- **新增回归**：`dev/tests/customer-id-alignment.test.sh` 钉住 field **内部**五处客户 id 一致
  （清单 / compose 片段 / evidence cells / atlas cells / BFF `allowed_tenants`），沙箱从零
  生成 + 现场 `configs/` 双段校验；`dev/tests/add-customer.test.sh` 钉住登记是否幂等、
  注销只退登记（数据默认保留）、以及「目录末段不是 cust_id 时拒绝 `--purge-data`」。
- 口径说明：这些校验**只做 field 内部自洽**。`cells.json` 不服务中心 / 网关，客户 id 与
  网关绑定的 `tenant_id` 是否相同是网关侧的事，两套系统**没有共享校验**。

### 默认库走人（不向后兼容）

- **删掉 `evidence-postgres` / `atlas-postgres` 两个默认库容器与它们的命名卷**，
  连同 `DATABASE_URL`、`EVIDENCE_PG_DATA`、`ATLAS_PG_DATA`、`EVIDENCE_PG_HOST_PORT`、
  `ATLAS_PG_HOST_PORT`、`EVIDENCE_OBJECTS_DIR` 六个现场变量。
  它们服务的是「未登记客户的默认后端」，而现场每个客户都有自己的库 —— 那个库从头到尾
  没人读。留着它只有一个效果：让「数据落错库」这件事有可能发生。
- `wist-evidence` **0.3.0**：`[[storage.cell]]` 必填且 ≥1 条（一条 = 一个客户）；
  未登记的 `cust_id` 写入 **400 `evidence_customer_unregistered`**（不再落 fallback）；
  写探针改成**每个客户各投一条**（原来打的是保留客户 `c-probe`，没默认库后就是未登记）；
  `/healthz` 始终回显 `cells` 清单（`cust_id` + index/objects 类型，不含连接串）。
- `wist-atlas` **0.5.0**：`serve` 没有客户清单就**直接不启动**（以前落 `DATABASE_URL`）。
  单客户站点也要登记一条 cell。
- `wist-field-api` **0.7.4**：预签名能力只认 `s3`（`mixed` / `file` / 探测不到都走代理读正文）；
  `/healthz` 回显启动时的客户清单（`customers.mode` / `customers.ids` / `auth`）。
- **升级顺序**：先把客户登记齐（`add-customer.sh`）→ `gops sys localize` →
  `gops run stop && gops run start`。以前只靠默认库跑的单客户站点，必须先把自己登记成
  一个 cell（`cust_id` = 原来的 `EVIDENCE_TENANT`），否则升级后 evidence / atlas 起不来。
  启动顺序上不再 `depends_on` 客户 PG（它们是动态生成的服务）：库里没就绪时
  evidence / atlas 会重启重试，直到 PG 可连。
- 版本：`EVIDENCE_IMAGE_TAG` → `v0.3.0-alpha`，`ATLAS_IMAGE_TAG` → `v0.5.0-alpha`，
  `FIELD_API_IMAGE_TAG` → `v0.7.4-alpha`（`wist-field-web` 不变）。

> 本版本把 M1.7 的 S1–S5 全接上了；剩下 G1（网关 OML 改发客户号）—— 那一步要**和
> 切 OML 同一轮**做，不然旧 OML 发的 UUID 会被当成未登记客户拒掉（详见
> `docs/atlas-m1.7-tasks.md` §6）。

## 0.4.1-alpha · 2026-11-11

- **修 CI**：`sys/docker-compose.yml` 用 `include` 引入 `configs/cells/compose.yml`，
  而 `configs/` 是现场态（不入库）→ 干净 checkout 上 `docker compose config` 报
  `no such file or directory`，release 的 verify 阶段直接失败。
  verify 现在先用入库骨架（`sys/configs/cells/compose.yml`）铺一份再渲染。
  （本地/现场不受影响：`init-stack.sh` 本来就会兜底创建它。）

## 0.4.0-alpha · 2026-11-11

**多客户 data-field**（一栈服务多客户、数据物理隔离、使用前先选客户）。

### 新增

- **`sys/scripts/add-customer.sh <cust_id>`**：加一个客户的**一条命令**——
  建 `<FIELD_DATA_ROOT>/<cust>/{pg,objects}`、写该客户的 DB URL 密钥、维护客户清单
  `configs/cells/cells.json`、并从清单全量生成 compose 片段 `configs/cells/compose.yml`。
  客户清单放 `configs/`（protect 区）而不是 `sys/`：**升级不覆盖**。
- **compose `include`**：主 compose 引入 `./configs/cells/compose.yml`，所以客户的 PG
  仍归 `gops run start` 管（不是游离的 `docker run`）。骨架由 `init-stack.sh` 兜底创建。
- **`FIELD_DATA_ROOT`**（默认 `./customers`）：多客户数据根，容器内挂到 `/data-customers`。
- 证据服务的 `[[storage.cell]]` 由 `init-field-config.sh` 从 cells.json 渲染；
  BFF 的 `allowed_tenants` 同源渲染（避免两份客户名单分叉）。

### 跟版

`wist-evidence 0.2.0-alpha`（多客户存储路由）、`wist-field-api 0.7.0-alpha`
（`allowed_tenants` / `/api/session` / 指标按客户过滤）、`wist-field-web 0.2.8-alpha`（选客户）。

### 升级注意

- **顺序**：先升 evidence（0.2.0 之前的镜像会**静默忽略** `[[storage.cell]]`，
  数据全落 default —— 不报错、不丢数据，但也不隔离）。
- 单客户站点：不建 `cells.json` → 无 `storage.cell`、`allowed_tenants = []`，
  行为与 0.3.x 完全一致。
- 多客户站点：客户清单变了必须 `gops sys localize`（重渲 evidence/BFF 配置）再 `gops run start`。
- 指标按客户隔离依赖数据里的 `tenant_id` label（网关绑定写入）；部署后先验一次
  `curl -s http://metrics:8428/api/v1/labels | grep tenant_id`。
- 已知缺口：`/api/atlas/*` 暂不按客户过滤（atlas 租户是独立 UUID）。


## 0.3.1-alpha · 2026-11-11

- **多客户（切换式）落地**：PG / 指标 / 证据正文 / 凭据摘要表 的落点改成可覆盖变量，
  默认值**等于既有落点**（命名卷 / `./data`）——升级不会搬数据：

  | 变量 | 默认 | 多客户时 |
  |---|---|---|
  | `EVIDENCE_PG_DATA` | `evidence-pgdata`（卷） | `/srv/wist-field/<cust>/pg/evidence` |
  | `ATLAS_PG_DATA` | `atlas-pgdata`（卷） | `/srv/wist-field/<cust>/pg/atlas` |
  | `VM_DATA` | `metrics-data`（卷） | `/srv/wist-field/<cust>/vm` |
  | `EVIDENCE_OBJECTS_DIR` | `./data/evidence-objects` | `/srv/wist-field/<cust>/objects` |
  | `FIELD_API_STORE_DIR` | `./data/field-api` | `/srv/wist-field/<cust>/field-api` |

  容器 source 写成「卷名或路径」，compose 自己判断；`init-stack.sh` 会提前把路径型的
  落点建好（这是“docker 把 bind 源建成 root:root”那类问题的前置）。
- **定位明确：切换式**。一个站点一套栈、同一时刻服务一个客户；多客户 = 换落点 + 换
  `EVIDENCE_TENANT`。**不做** BFF 多租户授权（`Caller.tenants` / `?tenant=` / 聚合列表），
  也不做同宿主并行多实例（那需要先把 `name:` / `container_name` / 端口全部参数化）。
- README 新增「多客户（切换式）」：绑定契约（客户 ID = `EVIDENCE_TENANT` = 目录名 =
  数据面 `cust_id`）、切换五步、三条硬约束（先与数据面协调 / 先备份 / `perms.allow_external`）。
- `sys-prj.yml` 补 `perms.allow_external` 的声明示例（数据根在栈外时必须开）。

## 0.3.0-alpha · 2026-11-11

**结构性变更：`configs/` 从「种子拷贝」改为「模板渲染」**（与 `wist-gateway-stack` /
`wist-cred-stack` / `wist-center-stack` 同一套）。

### 为什么

旧做法是 `init-stack.sh` 按「只补缺」把 `sys/configs/` 拷到栈根 `configs/`。代价是
**栈升了、运行态那份还是旧的**：新加的配置项永远不生效，而排查时看到的是一份“看起来对”
的文件。0.2.8 加 `[metrics] write_url` 就是这么丢的 —— 种子里有、`configs/` 里没有，
接入页因此不显示运行指标写地址。

### 改了什么

- **新增 `_gal/work.gxl` + `sys/workflows/operators.gxl`**：`gops sys localize` 现在会执行
  `gx run localize`（galaxy-ops ≥ 1.3.4 / galaxy-flow ≥ 0.14）。此前本栈是纯
  `docker-compose` 类型，没有这两个文件，`localize` 找不到流程就**静默跳过**。
- **`sys/configs/` 下的四份配置改为 `*.tpl`**：
  `field-api.toml` / `cred.toml` / `wist-evidence.toml` / `nginx.conf`。
  非密钥的部署值换成 handlebars 占位符（`{{...}}`），由 `gx.tpl` 渲染成字面量；
  **`${SEC_…}` 原样保留**，仍由服务启动时从 `.wist/sec-value.yml` 展开（密钥不落盘）。
- **新增 `sys/scripts/init-field-config.sh`**：从栈根 `.env` 生成三份 `*.value.json` 渲染值
  （幂等；内容不变不碰 mtime）。之所以是脚本而不是 GXL 里的 `printf`，因为 GXL 不还原
  `\"` 而 Ubuntu 的 `/bin/sh` 是 dash —— 会写出非法 JSON，且 macOS 上看不出来。
- **新增 `sys/scripts/lib/env-defaults.sh`**：`.env` 读取器从 `init-stack.sh` 里抽出来共用。
- **`init-stack.sh` 不再拷 `configs/`**：只留目录 / 密钥文件 / 自注册 setup code /
  cred 材料自检 / web TLS；`configs/` 的权限收尾保留（所有文件 → 0644）。
  `FORCE_CONFIGS=1` 与「种子与运行态不一致」的提示**一并删除** —— 不再需要。
- **新增 `EVIDENCE_TENANT`**：`[evidence].tenant`（客户 id）原本是写死在种子里的 `c-001`，
  改成模板后必须能按站点覆盖，否则现场改了会被下一次 localize 盖回去。
- **`sys-prj.yml` 补齐现场态声明**：`configs` 进 `ignore` / `protect` / `backup`，
  `identity` 进 `contract`（web 证书 CA + cred 自注册材料，丢了要重新发券注册），
  `.wist` 进 `backup`（setup code 是随机生成的，丢了接入流程作废）。
  少了这几条，`gops prj upgrade` 回滚时按 `protect ∪ contract ∪ backup` 排除代码快照，
  `configs/` 有被当成代码一起回退的风险。

### 升级注意

- **升级后 `configs/` 会被重渲**：现场在 `configs/` 下做过的改动**会丢**。
  站点值请写 `values/<系统>/sys_value.yml`（`EVIDENCE_TENANT` / `*_PUBLIC_HOST` /
  `FIELD_API_*` 等），产品默认写 `sys/setting/vars.yml`。
- 机器上必须有 **gx**（`gx --version` ≥ 0.14）：没有的话 `gops sys localize` 会打
  `WARN: 跳过阶段流程 localize：…`，configs 不会被重渲（栈还能跑，但配置停在旧版本）。
- compose 里那一组 `EVIDENCE_READ_PORT` / `FIELD_API_*` 环境变量**这一版仍保留**：
  配置渲染被跳过时服务还能自己展开（过渡兜底）。0.4.0 删除。

## 0.2.9-alpha · 2026-11-11

- **跟版 `field-web v0.2.7-alpha`**：左下角版本号不再渲染成 `vv0.2.6-alpha`
  （CI 传的是带 `v` 的 git tag，UI 又拼了一个），且标签由 `wist-field-api`
  改为 `wist-field-web` —— 那个号是前端构建版本，和 BFF 的 0.6.x 不是一条线。
- 其余组件不变：`field-api v0.6.7-alpha` / `evidence v0.1.15-alpha`。

## 0.2.8-alpha · 2026-11-10

- **修 `init-stack.sh` 把 `.wist` 收成 `0700` 导致 evidence 起不来**：该目录是**只读挂进容器**的，
  而 `evidence` / `field-api` 以 `10001:10001` 运行；`0700`（属主 root）让容器 `stat` 不到里面的
  文件，症状是 `secrets file not found: /sec/sec-value.yml` —— 配置和密钥明明都在，只是没权限。
  现在按挂载契约给到 `2750`、属组 = 容器 gid（`CONTAINER_GID` 可覆盖）；以非 root 跑且不在
  该组时退回 `0755/0644` 让栈能起，并提示随后用 root 执行 `gops sys perms --apply` 收紧。
- **`init-stack.sh` 识别「被 docker 建成目录」的 bind 源**：先 `up` 再 init 时，缺失的
  **文件级** bind 源（如 `configs/field-api/cred.toml`）会被 docker 建成同名目录，之后
  复制被跳过、容器报 `read ...: Is a directory` / `mount ...: not a directory`。空目录现在
  自动清掉并补文件，非空则报错停下；`/cred` 下由同一挂载点产生的
  `identity/field-api/cred/cred.toml` 目录也一并清理。
- **接入页「运行指标」的写端点改为由配置生成**：`field-api.toml` 新增 `[metrics] write_url`
  （**数据面视角**的 VM 写端点，与 `atlas.sink_url` 同性质），栈变量新增
  `METRICS_SINK_PUBLIC_HOST`。三条输入通道因此各有自己的数据面主机名 ——
  证据 `EVIDENCE_SINK_PUBLIC_HOST`、资产 `ATLAS_INGEST_PUBLIC_HOST`、指标 `METRICS_SINK_PUBLIC_HOST`；
  端口仍由各自的 `EVIDENCE_SINK_HOST_PORT` / `ATLAS_INGEST_HOST_PORT` / `VM_HOST_PORT` 单点决定。
  BFF 把 `write_url + /api/v1/import` 交给接入页，**页面不再手写地址**
  （原来前端写的是 `WIST_METRICS_ENDPOINT`，与实际用的 `CONSOLE_VM_ENDPOINT` 不一致）。
- **`*_PUBLIC_HOST` 与 `*_BIND_IP` 是一对**：域名解析到站点地址、bind 却还在 `127.0.0.1` 时，
  端口只挂在 loopback 上，别的机器拨不进来。三条输入通道（18800 / 18801 / 18428）要对外时，
  必须同时把对应的 `*_BIND_IP` 设成 `0.0.0.0`。
- 组件跟版：`field-api v0.6.7-alpha` / `field-web v0.2.6-alpha`。`[metrics] write_url`
  与接入页样例对齐在这两版里 —— **不跟版时这几项配置不生效（也不会报错）**。
  其余不变：`evidence v0.1.15-alpha`。

## 0.2.7-alpha · 2026-11-09

- **跟版 `field-api v0.6.6-alpha`**：`[verify].audience` 支持 `${…}` 展开。
- **新增栈变量 `FIELD_API_AUDIENCE`**（产品默认 `wist-field-api`）：认证系统名是
  部署事实 —— 它必须等于 cred 侧那个 peer 的名字，不同站点往往不同名（例：`local-field-alpha`）。
  现在在 `values/<系统>/sys_value.yml` 里设一次就行，不用再改 `configs/field-api/cred.toml`
  （那份是现场态，升级也不会被覆盖，容易忘而得到 401 `audience_mismatch`）。
- **已有站点要注意**：现场 `configs/field-api/cred.toml` 里如果写的是字面量（`wist-field-api` 或
  别的名字），继续用没问题（字面量原样生效）。想改由变量管就把那行换成
  `audience = "${FIELD_API_AUDIENCE}"`（或 `FORCE_CONFIGS=1 bash sys/scripts/init-stack.sh`），
  并在 `values/` 里设 `FIELD_API_AUDIENCE`，然后 `gops sys localize && gops run start`。

## 0.2.6-alpha · 2026-11-09

- **`init-stack.sh` 现在自己读栈根 `.env`**（显式传入的环境变量优先）。以前手工跑只会
  回落 `WEB_DOMAIN=localhost`，web 叶证书签成 `SAN: localhost` —— 看起来“证书有了”，
  实际与站点域名不符（浏览器报名字不符，cred 拨号也会证书校验失败）。不 `source` 而是逐行解析，
  `.env` 里的内容不会被当作 shell 执行。
- **修正 `.wist/sec-value.yml` 的路径**：README / compose / evidence 配置注释写的是
  `sys/.wist/...`，实际读取的是**栈根** `.wist/...`（compose 挂 `./.wist:/sec:ro`，
  `init-stack.sh` 也只检查栈根）。按旧文档放文件会得到
  `secrets file not found: /sec/sec-value.yml`，evidence 无限重启。
- 组件版本不变：`field-api v0.6.5-alpha` / `field-web v0.2.5-alpha` / `evidence v0.1.15-alpha`。

## 0.2.5-alpha · 2026-11-09

- **「接入」页展示的写端点不再硬编码 `127.0.0.1`**：新增栈变量
  `EVIDENCE_SINK_PUBLIC_HOST` / `ATLAS_INGEST_PUBLIC_HOST`（产品默认 `127.0.0.1`，与原行为一致）。
  `field-api.toml` 的 `[integration].sink_url` / `[atlas].sink_url` 改为
  `http://${*_PUBLIC_HOST}:${*_HOST_PORT}` 渲染 —— 不同部署实例（各站点 / 各客户的域名或
  内网地址）在 `values/<系统>/sys_value.yml` 里填一次就行，不用再改配置文件。
- 端口仍只有一个来源：证据写端口 `EVIDENCE_SINK_HOST_PORT`、资产写端口 `ATLAS_INGEST_HOST_PORT`。
- **已有站点要注意**：现场 `configs/field-api/field-api.toml` 是 `init-stack.sh` 从 `sys/configs/`
  复制出来的现场态，升级**不会**覆盖它。想用新变量就同步这份种子
  （`cp sys/configs/field-api/field-api.toml configs/field-api/field-api.toml`，
  或 `FORCE_CONFIGS=1 bash sys/scripts/init-stack.sh`），然后 `gops sys localize && gops run start`。
  没同步的旧配置照样能跑（继续用硬编码地址），不受影响。
- 组件版本不变：`field-api v0.6.5-alpha` / `field-web v0.2.5-alpha` / `evidence v0.1.15-alpha`。

## 0.2.4-alpha · 2026-11-09

- **发布对齐 `wist-cred-stack`**：打 tag 后自动产部署包（`wist-field-stack-<tag>.tar.gz`）、
  建 GitHub Release，并把同一个包同步到 COS（`<prefix>/<tag>/` 与 `<prefix>/latest/`，
  带 `x-cos-meta-artifact-sha256` 元数据）。`<prefix>` 默认 `wist-field-stack`，由 `COS_PREFIX` 覆盖。
- **`sys/merged_vars.yml` 改为入库文件**：改 `sys/setting/vars.yml` 后跑 `gops sys update`，
  两份一起提交（部署包靠 `git archive` 带它走）。
- **`.env.example` 与 `sys/merged_vars.yml` 逐键对齐**（新增 `dev/tests/env-example-drift.test.sh`，
  CI 用的就是这份 `.env.example` 渲染 compose）；新增 `dev/lint.sh`（shellcheck 两道门）。
- 组件版本不变：`field-api v0.6.5-alpha` / `field-web v0.2.5-alpha` / `evidence v0.1.15-alpha`。

## 0.2.3 · 2026-11-09

- **发布火车**：`field-api v0.6.5-alpha` + `field-web v0.2.5-alpha` + `evidence v0.1.15-alpha`。
- **证据按调查命令 id（`cmd_id`）读与筛**：详情 / 预签名 / 正文代理读的路径 key 接受
  `cmd_id`（发起调查的人手里只有这个）；列表支持 `?cmd_id=`，页面查询栏以它为主位，
  列表新增「命令 id」列。
- **「接口可用性」页拆成三个 tab**（探活结果 / 证据读取 API / 资产拓扑 API）：
  页面不再维护第二份接口清单；证据读接口清单由 BFF 自己输出的 OpenAPI 提供。
- **资产拓扑画布组件化**：删除 `atlas-web` 容器与 nginx 的 `/atlas/` 反代，数据统一走
  BFF 的 `/api/atlas/*`；画布升到 `wist-atlas-graph 0.5.1`（网络归属过滤、选中 2 秒快捷操作等）。
- **atlas 读接口要令牌**：新增栈变量 `ATLAS_API_TOKEN`（产品默认是**空串** —— atlas 拿到空串
  会拒绝启动，读接口不允许“谁都能读”）。现场在 `values/<系统>/sys_value.yml` 给一个随机值；
  compose 同时以 `WIST_ATLAS_TOKEN` 传给 atlas、以 `SEC_ATLAS_API_TOKEN` 传给 field-api
  （对应的 `[atlas] auth_token`）。
- **只保护读接口**：`/healthz`、`/internal/atlas`（数据面写入，已只绑环回）、
  `/api/openapi.json`、`/api/docs` 仍然不要令牌。
- **已有站点要注意**：现场 `configs/` 是 `init-stack.sh` 从 `sys/configs/` 副本出来的
  （gitignore 的现场态）。升级后要把 `[atlas] auth_token = "${SEC_ATLAS_API_TOKEN}"` 同步进
  现场的 `configs/field-api/field-api.toml`，否则 BFF 手里没有令牌，atlas 会回 401。
- **开发**：`dev/dev-image.sh` 支持 `--evidence`，证据服务的改动也能用本地镜像验证。

## 0.2.2 · 2026-11-07

- 跟版 `field-api v0.6.4-alpha` + `field-web v0.2.4-alpha`。
- **「运行指标」页改成四层表达**：`1 · 业务层` → `2 · 服务层` → `3 · 中间件层` → `4 · 计算资源层`。
  业务层的主机归属来自 `sys/configs/field-api/field-api.toml` 的 `[[business.units]]`
  （配置里给了注释模板，默认未启用）—— **不下沉到数据面**，改归属不用重启 wparse / agentd。
- 中间件层当前是空态：`container_*` / `kafka_*` 有契约，等 agentd 开 provider。
- 接口只做加法：`/api/metrics` 多 `business` / `unassigned_agents` 两个字段，原有字段与语义不变。

## 0.2.1 · 2026-11-07

- 跟版 `field-api v0.6.3-alpha` + `field-web v0.2.3-alpha`。
- **「运行指标」页补上主机侧**：主机名 / IP / OS / 架构、负载（1m/5m/15m）、内存使用率、
  系统盘使用率与容量、最紧张的挂载点、运行时长、进程数；趋势从 4 张变 8 张（主机四条在前）。
- 接口只做加法：`/api/metrics` 的每个 agent 多一个 `host` 块，原有字段与语义不变。


## 0.2.0 · 2026-11-06

- **改名：`wist-console-stack` → `wist-field-stack`**：仓名、compose 项目名、容器名
  （`wist-field-stack-*`）、网络内服务名（`console` → `field-api`）全部跟着改；镜像跟版
  `wist-field-api v0.6.1-alpha` + `wist-field-web v0.2.1-alpha`（web 反代上游已改成
  `field-api:8080`）。这两个版本只是把发版流水线换成原生分架构构建，镜像内容与
  0.6.0 / 0.2.0 一致。
- **变量与路径全部改名**：`CONSOLE_REGISTRY` / `CONSOLE_IMAGE_TAG` / `CONSOLE_WEB_IMAGE_TAG`
  → `FIELD_REGISTRY` / `FIELD_API_IMAGE_TAG` / `FIELD_WEB_IMAGE_TAG`；
  `CONSOLE_ADVERTISE_HOST` / `CONSOLE_CRED_URL` / `CONSOLE_CRED_CA_FILE` /
  `CONSOLE_CRED_INSECURE_TLS` / `CONSOLE_REQUIRE_CRED_SIGNATURE` → `FIELD_API_*`；
  `configs/console` → `configs/field-api`、`console.toml` → `field-api.toml`；
  `identity/console/cred` → `identity/field-api/cred`；`data/console` → `data/field-api`
  （容器内 `/var/lib/wist-field-api`）。站点 `values/` 里的同名项要一起改。
- **凭据侧也改名（= 一次重新接入）**：cred 认证系统 audience 改为 `wist-field-api`，
  密钥项改为 `SEC_FIELD_API_PEER_SETUP_CODE`，ingress 操作员头改为 `x-field-operator`。
  旧 `wist-console` 认证系统的令牌与摘要不再可用；在 cred 里新建 `wist-field-api` 系统、
  重新签发令牌即可，**不需要改代码**。
- **卷与数据不复用**：项目名变了，卷名随之为 `wist-field-stack_*`。旧的
  `wist-console-stack_*`（PG / VM 数据）留在宿主上不再被引用，确认不要后
  `docker volume rm` 自行清理。
- **升级步骤**：
  1. 先停旧栈：`gops run stop`（或 `docker compose -p wist-console-stack down`，别加 `-v`）；
  2. `bash sys/scripts/init-stack.sh`（补 `SEC_FIELD_API_PEER_SETUP_CODE`、建
     `data/field-api` 与 `identity/field-api`）；
  3. `gops sys localize` → `gops run start`；
  4. 打开页面走 `/__init` 重新接入，然后用新令牌登录。

## 0.1.30 · 2026-11-06

- 跟版 `console v0.5.0-alpha` + `console-web v0.1.17-alpha` + `evidence v0.1.14-alpha`（把 0.1.29 之后的两版一起带上）。
- **展示名改为「数据场 · 现场视图」**（原「星象台」）：现场由三类信号构成 —— 发生过什么（证据）、
  由什么构成（资产）、现在跑得怎样（指标）。只读，不动手；仓名 / 镜像名 / 服务名不变。
- 顺便跟上的两个能力：`console` 新增 `GET /api/evidence/capabilities`（证据后端自述，
  证据页据此选正文通路，不再先撞 501 再回落）；`console-web` 的运行指标页对齐“场”的口径
  （静默 = 场缺一块，不是值为 0）。
- `evidence` 的 `/healthz` 多一个 `objects.kind`（部署自述）：本地文件存储下证据页直接走
  BFF 代理读，不再先发一个必然 501 的 `:presign`。新增字段，老调用方不受影响。

## 0.1.29 · 2026-11-06

- 跟版 `console v0.4.0-alpha` + `console-web v0.1.15-alpha`。
- **「运行指标」页上线**：不再是一个占位页。数据面把 agent 采集指标镜像进本栈的
  VictoriaMetrics（网关栈的 `CONSOLE_VM_ENDPOINT`），页面读这一份：概览（指标名 / 序列 /
  在报 agent / 采集窗口）、Agent 自观测表、单机四条趋势、按前缀折叠的指标目录。
- **口径边界写清楚**：引擎 / 管道统计（`wparse_*`）只写网关栈那份 VM，本页不展示；
  序列数比网关栈少是正常的。没配 `[metrics] base_url` 时 BFF 回 `503 metrics_not_configured`，
  页面会直接说缺哪项配置。

## 0.1.28 · 2026-11-05

- 跟版三个**只为同步 TCR 而重发**的镜像（代码零变更）：
  `EVIDENCE_IMAGE_TAG` → `v0.1.13-alpha`、`ATLAS_IMAGE_TAG` → `v0.3.3`、
  `ATLAS_WEB_IMAGE_TAG` → `v0.1.3-alpha`。
- 背景：它们的旧 tag 早于 release 工作流增加 TCR 推送，所以 TCR 上根本没有——
  栈切到 `CONSOLE_REGISTRY=/ATLAS_REGISTRY=dy-sec.tencentcloudcr.com/cloud` 时
  就是 `manifest unknown`。现在五个业务镜像（console / console-web / evidence / atlas / atlas-web）
  在两个源上都有。

## 0.1.27 · 2026-11-05

- 跟版 `console v0.3.1-alpha` + `console-web v0.1.14-alpha`。
- **接入配置简化**：证据 / 资产拓扑的示例不再新增 connector，直接复用现成的 `http_sink`
  （只覆盖 endpoint / fmt / headers），示例从五个文件减到三个。
- 「数据面接入」页按证据 / Atlas / 运行指标分开；顶部状态条新增「退出」。

## 0.1.26 · 2026-11-05

- 修 0.1.25 的一个手误：跟版 `console-web` 时把 `EVIDENCE_IMAGE_TAG` 也从
  `v0.1.12-alpha` 改成了 `v0.1.13-alpha`（而证据服务没发这个版本），
  结果 `gops run start` 在拉镜像时 `manifest unknown`。现已改回 `v0.1.12-alpha`。
- 只有这一个变量变了，其它镜像 tag 与 0.1.25 一致。

## 0.1.25 · 2026-11-05

- 跟版 `console v0.3.0-alpha` + `console-web v0.1.13-alpha`。
- **登录端点**：`POST /api/login`（契约由 `wist-cred-peer` 0.5 统一）—— 令牌 → 
  `{subject, roles, expires_at}`；前端因此能把「令牌不对」与「角色不够」分开说。
  其它接口仍然每请求带 Bearer，没有引入 session。
- console 侧修了 0.2.0 的**自注册启动死锁**（强制验签 + 公钥随注册下发 ⇒ 原本永远进不了 `/__init`），
  并把“运行中删掉身份材料”“client CA 读不了”这类降级状态提到启动期/页面上。
  所以 `CONSOLE_REQUIRE_CRED_SIGNATURE` 现在可以安全地开回 `true`（首次启动会 WARN 一句
  “验签延后”，注册完成后重启即强制）。
- web 侧：导航拍平为两段、概览只留“四域接没接上”、接口可用性页显示接口真实地址。

## 0.1.24 · 2026-11-05

真机起栈时踩的三个坑，都补上了：

- **console 容器缺 `CREDENTIALS_HOST_PORT`**：模板里的收数地址是
  `https://${CONSOLE_ADVERTISE_HOST}:${CREDENTIALS_HOST_PORT}/…`，变量不进容器就展不开，
  启动期直接拒（`unresolved environment variable`）—— fail-closed 是对的，但栈得把变量给足。
- **`SEC_CONSOLE_PEER_SETUP_CODE` 没有来源**：`init-stack.sh` 现在幂等生成
  （`crp_` + 32 hex，写入 `.wist/sec-value.yml`，0640）并提示去 `/__init` 填；
  不自动生成就只能自己编，那必然是弱口令。
- **种子 vs 运行态静默偏差**：`sys/configs/` 只补缺不覆盖，于是“栈升了、nginx 还是旧的”
  表现为 `/__init` 直接掉回 SPA。现在逐文件比对并列出差异，
  `FORCE_CONFIGS=1` 才覆盖（现场改过的端口/域名不会被默默冲掉）。

## 0.1.23 · 2026-11-05

- 跟版 `console v0.2.1-alpha`：修了 0.1.22 里那两处「配了但没生效」——
  `[publish].endpoint` 的 `${VAR}` 不展开、布尔开关只认字面值。
- 模板与 compose 对齐：`insecure_tls` / `require_signature` 改成**字符串**形式
  `"${CONSOLE_…}"`（BFF 启动时用“密钥文件 + 进程环境”展开），
  并把 `CONSOLE_*` 与 `CREDENTIALS_HOST_PORT` 真正传进 console 容器 ——
  否则模板里的 `${CONSOLE_ADVERTISE_HOST}` 永远是一串字面占位符。

## 0.1.22 · 2026-11-05

- **星象台自己向 cred 注册（P1）**：`console v0.2.0-alpha` + `console-web v0.1.12-alpha`。
  栈渲染 `[init]` + `[publish]`，首次启动只开 `/__init`：填 setup code + 接入券就完成登记，
  材料落进 `identity/console/cred/`，收数监听**自己起来**（不需要重启、也不需要再跑 join.sh）。
- 新变量：`CONSOLE_CRED_URL` / `CONSOLE_ADVERTISE_HOST` / `CONSOLE_CRED_CA_FILE` /
  `CONSOLE_CRED_INSECURE_TLS` —— 换注册入口、换信任锚、确知跳过校验都不用改配置文件。
  `CONSOLE_ADVERTISE_HOST` 空着时 console **启动期就拒**（地址会渲染成 `https://:18802/…`）。
- 前端：未接入时不再「满屏 503」，而是一页说清下一步并直给 `/__init`。
- `identity/` 下的材料（含 `server.key` 与 web CA 私钥）**移出版本库**；
  README 的接入流程按自注册重写，并把已从 cred 侧删除的 `--advertise` 清掉。

## 0.1.21 · 2026-11-05

- console `v0.1.13-alpha`：「接口可用性」多一条 **访问凭据（wist-cred）** ——
  `已登记 N 条凭据；收数监听在线` / `一条凭据都没登记（检查 cred 侧 endpoint）` /
  `收数监听不在运行`。凭据推送不通时，页面上一眼能看见，而不是满屏 401。

## 0.1.20 · 2026-11-05

- 接入说明修了一次真实的踩坑：`join.sh` 少给 `--advertise` 时，cred 的 peer 记录里
  **没有 endpoint**，表现成「已注册」但既不推送也不心跳；`peers.json` 里那条是空壳。
  README 现在把四个参数（`--dir` / `--host` / `--advertise` / `--roles`）和各自不给的后果
  写全，并说明 `CREDENTIALS_BIND_IP` 必须是 **cred 能到达的地址**（回环只有本机能连）。
- `init-stack.sh` 增加材料自检：audience 是不是 `wist-console`、`[verify].roles` 有没有
  `read`、`server.crt` 的 SAN 覆不覆盖本机名 —— 三种都会表现成「一切都对但永远 401」。
- 顺带修：脚本里提示文案中的反引号会被 shell **真的执行**（`gops sys perms --apply` 被跑了一次），
  改用单引号。

## 0.1.19 · 2026-11-05

- 修 0.1.18 的两个装不起来的问题：
  1. 凭据材料原来挂到 `/etc/wist-console/cred`（只读配置挂载的**子目录**），docker 在只读层里
     建挂载点会失败（`mkdirat ... Read-only file system`）→ 改挂顶层 `/cred`，
     `credentials.file = "/cred/cred.toml"`；
  2. `identity/console/cred` 目录缺失时同样起不来 → `init-stack.sh` 先建好。
- `server.key` 由接入命令写成 0600，而容器以 **uid 10001** 读它：`init-stack.sh` 不再擅自
  chmod，改为提示跑 `gops sys perms --apply`（Linux）。

## 0.1.18 · 2026-11-05

- **资产拓扑的数据面收进 BFF**：`/atlas/api/*` 不再由 nginx 直连 atlas-web，而是
  `/atlas/api/x → console /api/atlas/x → atlas /x`。以前 `/atlas/api/hosts` 不带令牌就能
  拿到全部主机，等于给令牌认证开了个后门。
  配套：atlas-web 读宿主页同一个 `sessionStorage` 令牌（`v0.1.2-alpha`），console-web
  两条 location 显式透传 `Authorization`（`v0.1.11-alpha`）。
- **浏览器入口上 TLS**：`web` 容器在 443 上终结 TLS（80 只留给容器健康检查、不发布到宿主）。
  证书由 `sys/scripts/init-web-tls.sh <域名>` 生成两级材料（web CA + 叶）到 `identity/web/`，
  `init-stack.sh` 幂等调用；`WEB_HOST_PORT` 现在指 **HTTPS**。
  访问令牌是 bearer，明文入口等于把凭据写在网线上 —— 这条不再可选。
- `WEB_DOMAIN` 变量：证书 SAN 里的域名（SAN 同时带 `localhost` 与 `127.0.0.1`）。
- console `v0.1.11-alpha` / console-web `v0.1.11-alpha` / atlas-web `v0.1.2-alpha`。

## 0.1.17 · 2026-11-05

- **认证改成接 `wist-cred`（`auth.mode = "cred"`），删掉 0.1.16 的 `dev` 直通**。
  `dev` 是个安全问题：计算区界面默认谁都能进，且审计里没有操作员身份。
  现在浏览器要用 `wcr_…` 访问令牌，BFF 用 `wist-cred-peer` 的摘要表验（401/403 分开）。
- `console` 新增 mTLS 收数端口 `${CREDENTIALS_BIND_IP}:${CREDENTIALS_HOST_PORT}`（默认 18802），
  材料挂 `./identity/console/cred`（由接入命令写入），摘要表落 `./data/console/`。
- `init-stack.sh` 会建 `data/console` 并检查 `identity/console/cred/cred.toml`：
  缺材料时**明确提示**（console 会拒启，不是静默降级）。
- console `v0.1.11-alpha` / console-web `v0.1.10-alpha`。

## 0.1.16 · 2026-11-05

- **修：浏览器直接打开时会得到 `401 console_operator_missing`**。根因是种子里的
  `auth.mode = "ingress"`（要入口注入 `x-console-operator`），而本栈的唯一入口只绑回环，
  根本没有反代。现在种子改成 `dev`：`http://127.0.0.1:8088/` 直开即用。
- 切回 `ingress` 的条件写进了 `console.toml` 注释与 README：**把 `WEB_BIND_IP` 改成
  非回环地址之前必须先切**，否则要么打不开、要么审计里没有操作员身份。

## 0.1.15 · 2026-11-05

- **证据 / 资产两条写入链路语义对齐**（都是「谁的 + 内容」，无认证）：证据是
  `{cust_id, cmd_id, content}`，资产是 `{cust_id, content}` —— atlas 没有「命令」这个对象，
  用快照自己的 `snap_id` 判重，所以不强制一个不参与判重的 `cmd_id`。
  atlas 新增 `POST /internal/atlas`（`content` 是 DSNAP 记录），宿主端口
  `${ATLAS_INGEST_BIND_IP}:${ATLAS_INGEST_HOST_PORT}`（默认 18801）。
- **集成 VictoriaMetrics**（`metrics` 服务，默认宿主 18428）：数据面用 wparse 自带的
  `victoriametrics_sink` 推进来，星象台的「接口可用性」多一条「运行指标存储」。
  做法与 `wist-gateway-stack` 一致（同一套镜像与 base 参数）。
- atlas 开启**写探针**（`ATLAS_PROBE`，默认 on，5 分钟一条）：往保留租户
  `00000000-0000-4000-8000-00000000a7a5` 写一份最小快照，`/healthz` 带 `probe` 块；
  不变的是图谱不脏（固定 `snap_id`，同一次 upsert）。
- 示例配置多了两个文件：`connectors/sink.d/40-atlas_sink.toml`、
  `topology/sinks/business.d/atlas_uplink.toml`、`topology/sinks/infra.d/metrics_uplink.toml`。
- console `v0.1.10-alpha`：`[metrics] base_url` 探活、`[atlas] sink_url` 接入示例。

## 0.1.14 · 2026-11-05

- **证据服务的写入契约改成三字段** `{cust_id, cmd_id, content}`（evidence `v0.1.12-alpha`）：
  不再有站点 token、`[sink].auth`、旧信封（`IVSREP`）—— 尚未上线，不留兼容分支；
  认证改由 P1 的 HTTPS 双向认证接管。`sec-value.yml` 不再需要 `SEC_EVIDENCE_SINK_TOKEN`。
- 证据服务新增**写探针**（每 5 分钟一条真证据，24h 自动清），`/healthz` 的 `probe` 块
  被星象台「接口可用性」页读出来显示（console `v0.1.9-alpha`）。
- console-web `v0.1.9-alpha`：修「页面能开、所有 `/api` 挂掉」—— 上游容器重建后 nginx
  拿着旧 IP 不再重新解析；现在 `/api` 与 `/atlas/` 都能自动跟上。
- 证据读端口收敛成**一个栈级变量** `EVIDENCE_READ_PORT`（默认 `8443`）。
  之前 `8443` 硬编码在三处（evidence 的 `[read].listen_addr`、compose 健康检查、
  console 的 `evidence.base_url`），改一个就得手动改另外两个。
- 注意：运行态 `configs/evidence/wist-evidence.toml` 与 `configs/console/console.toml`
  需要同步成 `${EVIDENCE_READ_PORT}`（init 脚本只补缺不覆盖）。

## 0.1.13 · 2026-11-04

- console `v0.1.8-alpha`：代理读正文的响应补 `cache-control: no-store` 与
  `x-content-type-options: nosniff`（证据正文不进浏览器 / 中间代理缓存）。
- 说明：该镜像的 CI Release 卡在 GitHub macOS arm64 runner 容量
  （`job was not acquired by Runner of type hosted`），本次是用同一提交的 CI 产物
  在本地构建出的同名镜像；runner 恢复后以 CI 产物为准（同一提交，内容一致）。

## 0.1.12 · 2026-11-04

- 「打开正文」在本地文件存储下也能用了：evidence `v0.1.10-alpha` 新增
  `GET /internal/evidence/{id}/content`（代理读正文），console `v0.1.7-alpha` 把它接到
  `/api/evidence/{id}/content`，console-web `v0.1.8-alpha` 在预签名不可用时自动降级到这条路。
- evidence `v0.1.10-alpha` 另外：索引有、对象没了回 502（不是 404）；5xx 不回显后端路径。

## 0.1.11 · 2026-11-04

- 证据正文改成**两种落点**（`wist-evidence v0.1.7-alpha`）：
  - 默认 `objects.kind = "file"`：宿主 `./data/evidence-objects/`，重启不丢，
    可直接 `find` / `zstd -dc` 看（测试与现场核对用）；
  - 生产切 `objects.kind = "s3"`（腾讯 COS / MinIO），支持 60s 短签名 URL。
- `init-stack.sh` 建好 `data/evidence-objects` 并给到 0777（容器内 uid 10001）；
  不先建目录的话 compose 会建一个 `root:root` 的，证据服务写不进去。
- **已知差异**：本地文件模式不签发预签名 URL，页面「打开正文」会回
  `501 evidence_presign_unsupported`（要看正文直接读文件，或切 s3）。

## 0.1.10 · 2026-11-04

- console-web `v0.1.7-alpha`：「接口可用性」页删除「怎么读这张表」一节。

## 0.1.9 · 2026-11-04

- console `v0.1.6-alpha`、console-web `v0.1.6-alpha`：星象台新增「**接口可用性**」页（`#/health`）——
  逐条探活证据读端点 / 证据写端点 / 资产拓扑 API，带状态、延迟、最近检查与本次会话可用率，
  支持「立即检查」。证据读端点改为**真读**探活（鉴权 + PG 索引都会走到）。

## 0.1.8 · 2026-11-04

- console `v0.1.5-alpha`、console-web `v0.1.5-alpha`：星象台概览页新增「接口可用性」——
  证据读端点 / 证据写端点 / 资产拓扑 API 逐条探活，带状态、延迟、最近检查时间。
- `sys/configs/console` 增加 `integration.sink_health_url = "http://evidence:8080/healthz"`：
  写端点（数据面视角的 `sink_url`）BFF 到不了，探活另走容器网络里的写监听（8080）。

## 0.1.7 · 2026-11-02

- console-web `v0.1.4-alpha`：修「数据面接入」页版式（codeblock 结构）、四个页面与页头对齐、
  证据筛选条改用独立栅格。

## 0.1.6 · 2026-11-02

- 星象台新增「数据面接入」页（`#/ingest`）：写端点 / 认证 / 允许的 kind，
  以及连接器、sink 分组、环境变量三段可一键复制的配置（由 BFF `GET /api/integration` 生成）。
- console `v0.1.4-alpha`、console-web `v0.1.3-alpha`；`sys/configs/console` 增加 `[integration] sink_url`。

## 0.1.5 · 2026-11-02

- 新增 [`examples/warp-parse/`](examples/warp-parse/)：可**直接 copy** 的连接器 + sink 分组，
  配 `EVIDENCE_SINK_URL` / `EVIDENCE_SINK_TOKEN` 即可把 `IVSREP` 写进证据库。
- 证据服务升到 `v0.1.6-alpha`（写端点支持 Basic：`username` = 站点 token）。

## 0.1.4 · 2026-11-02

- 跟进展示名「**星象台 · 证据与观测**」（console-web `v0.1.2-alpha`）；
  「运维台」字样全部去掉，避免承诺不存在的操作能力。

## 0.1.3 · 2026-11-02

- 跟进上游改名：「采集量」→**运行指标**（console `v0.1.3-alpha` 的 health 键 `metrics`、
  console-web `v0.1.1-alpha` 的路由 `#/metrics`）。

## 0.1.2 · 2026-11-02

- 修 gops 下的运行态路径：`gops` 用**栈根**作为 compose 的 project directory，
  所以 `./configs` / `./.wist` 在栈根；新增 `sys/scripts/init-stack.sh` 把 `sys/configs` 种子复制过去（只补缺）。
- `EVIDENCE_PG_PASSWORD` / `ATLAS_PG_PASSWORD` 进 `sys/setting/vars.yml`：
  不进 vars 的话 `gops sys localize` 生成的 `.env` 会丢它们，容器会拿到空串。
- README 补充：手动 `docker compose` 也要带 `--project-directory .`，否则挂载指错。

## 0.1.1 · 2026-11-02

- 镜像 tag 跟进上游：`wist-evidence v0.1.5-alpha`（原生编译 + 镜像只打包）、
  `wist-console v0.1.2-alpha`（同一构建方式）。
- 已在本机完成端到端验证：写入 → 索引 → 列表/详情 → 60s 短签名；`/atlas/` 子路径反代正常。

## 0.1.0 · 2026-11-02

首个骨架：计算区一体化编排（证据 + 资产拓扑 + 运维台）。

- 组件：`web`（console-web）、`console`（BFF）、`evidence`、`atlas`、`atlas-web`、两个独立 PG；
- 浏览器只接触 `web`；`evidence` 的写端口（数据面 `http_sink` 直投）是唯一需要内网开放的接口；
- 证据服务的 sink token 以 `${SEC_...}` 作为**键**，明文不落配置文件；
- 两个 PG 刻意分开（证据与资产生命周期不同）；
- 镜像 tag 各自独立（五个仓分别发版），默认 alpha；
- 已知限制：`objects.kind = "memory"` 为默认值（重启即丢），生产要切 COS；
  `console` 的 `ingress` 模式要求入口注入 `x-console-operator`。
