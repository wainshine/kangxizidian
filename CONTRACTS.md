# 康熙楷 KangXi Kai · 对外契约（CONTRACTS）

> 文档ID：`KX-API-001`｜状态：生效 v2.6.4｜归属：主会话｜生效：`2026-12-01`
> 关联：[project.md](./project.md)「接口」、[README](./README.md)、[HANDOVER](./HANDOVER.md)、
> [治理规范](../yiAgent/docs/11-上下游接口.md)
> 一句话：本文件是**发布包与跨仓协作的合同**；代码/发布包与本文冲突时先停下对齐，
> 不得单方面按代码执行。本仓 `release/`、`work/` 均不入 git（见 `.gitignore`），
> 契约对象是**发布包**，不是 git clone。

## 1. 读谁（本仓的输入）

| 上游 | 提供方 | 入口（路径/接口） | 格式与版本 | 频率/时机 | 失败怎么办 |
|---|---|---|---|---|---|
| 《康熙字典》扫描件 | 書格 shuge.org（1716 内府刊本） | `康熙字典/` 14 册 PDF（3,869 页，约 12 GB；gitignored） | PDF 扫描件；sha 清单 `work/t00/pdf_sha256.txt` | 全量重建前 | 缺册/校验不符 → 中止，不用旧缓存冒替 |
| 正典字表 | 本仓数据层 | `work/seq/canonical.jsonl`（42,302 条 / 唯一基本区 16,567） | JSONL；字段见 [docs/DATA.md](./docs/DATA.md) | mapping 生成前 | 行数/口径不符 → 中止 mapping |
| 字头 mapping | 本仓 mapping 链 | `work/lead/mapping_block_v275.jsonl`（17,006 行；sha256 `1df8ba7375034db10671466e6c02dafbc4975575ad002ab37d49e3b8f4e60e1d`） | JSONL；`char/page/half/box` @150dpi | 每次构建 | 缺行/框越界 → 构建失败；**本版冻结，禁止重跑全量 mapping 生成**（BUILD-404/BF-61 未应用） |
| 页级几何 | 本仓几何链 | `work/lead/page_geometry.jsonl`（3,869 行；sha256 `0bf0dfce1496a143bfb12c84c829334392f6f800ceaf75fae2e7d25fcb73a43d`） | JSONL；`content_quad`/lattice 等 | 每次构建 | 缺失/行数不符 → 中止 |
| 页级线条带 | 本仓 pre-cut 数据 | `work/lead/page_line_bands.json`（27 rect；sha256 `d70038dd4d5227a6920d4dddb88a9b378a5ca55a1a76d55c3d083430444c22d4`） | JSON；页级 rect 列表 | 每次构建 | 缺失/解析失败 → 中止（禁止关掉 pre-cut 硬跑） |
| 参考字体 | LXGW WenKai（OFL 1.1） | `scripts/reffont.py`；默认 `work/font/_fonts/LXGWWenKai-Regular.ttf` | TTF；OFL 1.1（含 RFN） | QA/对比时 | 缺失 → QA/对比步骤失败；**不参与字形生成，不得改用系统宋体/黑体** |
| Python 运行环境 | 本机 | `.venv/`（Python 3.12；PyMuPDF/OpenCV/potrace/fontTools） | 见 [docs/PIPELINE.md](./docs/PIPELINE.md) | 每次构建/闸 | 依赖缺失 → 中止，不静默降级 |

**只读声明**：上表 `work/`、`康熙字典/`、`data/` 输入只读；需要上游变更时先改 changeset/mapping
并留证据，不得在构建过程中就地改写输入。

**输入校验**：mapping 行必须含 `char/page/half/box`，box 为 `[x0,y0,x1,y1]` @150dpi 且落在
content_quad 内；geometry 必须覆盖 3,869 页；扫描/闸产物必须带 `.sha256` sidecar。任一不符 →
fail-closed（非零退出），不得跳过。

## 2. 谁读我（本仓的输出）

| 消费方 | 消费内容 | 入口（路径/接口） | 格式与版本 | 兼容承诺 | 通知方式 |
|---|---|---|---|---|---|
| 字体使用者 | 安装用 TTF | `release/KangXiKai-v2.6.4/KangXiKai-Regular-v2.6.4.ttf` 或发布 zip | TTF/glyf，UPM 1000 | 家族名/字符语义按第 5 节 | README / RELEASE-NOTES |
| DSH_Font_Pipeline（下游） | 字体 + manifest + 闸报告 | 发布包目录/zip | 见产物清单 | 不变量按第 3 节 | 发版说明 + 本契约变更记录 |
| 审计/复核 | gate-report、FINALIZE、SHA256SUMS | 发布包目录 | JSON/Markdown | 只追加，不回写已冻结包 | 回执/审计报告 |

**产物清单**（可被下游消费的稳定文件；中间文件不算）：

| 产物 | 路径（发布包内） | 生成命令 | 是否可重建 | 是否入 git |
|---|---|---|---|---|
| 字体 TTF | `KangXiKai-Regular-v2.6.4.ttf` | `scripts/font_build.py` | 是（同输入） | 否（`release/` ignored） |
| 字表+来源 | `manifest-v264.json` | `scripts/make_manifest_from_stats.py` | 是 | 否 |
| 逐字 provenance | `provenance.json` / `provenance-detail-v264.json` | `scripts/font_build.py` / extras | 是 | 否 |
| 全闸报告 | `gate-report-v264.json` | `scripts/release_gate.py` | 是（需扫描复用绑定） | 否 |
| 文件校验和 | `SHA256SUMS` | `font_package.py` / finalize | 是 | 否 |
| finalize 凭证 | `FINALIZE.json`（包内）+ `../KangXiKai-v2.6.4.FINALIZE.json`（包外） | `release_gate.py finalize` | 否（冻结后不改） | 否 |
| zip | `release/KangXiKai-v2.6.4.zip` | `font_package.py` + finalize | 是（同包目录） | 否 |
| 发布清单 | `release/RELEASE-INVENTORY.tsv` | `scripts/release_inventory.py` | 是 | 否 |

## 3. 不变量

> 不变量 = 无论内部怎么改，对外永远成立的条件；每条都能用命令/闸验证。

| ID | 不变量 | 违反后果 | 验证方式 |
|---|---|---|---|
| INV-1 | 字体家族名 `KangXi Kai`、样式 `Regular`、`fontRevision=2.6.4` | 下游按名匹配失败 | `font_qa`（fontRevision_ok）+ fontTools name table |
| INV-2 | 字集 **17,006** 个汉字；glyph 数 17,007（含 `.notdef`） | 覆盖声明失真 | `font_qa` 的 `n_cmap`/`n_manifest`/`n_glyphs` |
| INV-3 | 全部字形为 headword-only 刻本真迹；provenance 全 `real`，无生成字 | 违反项目定义/许可口径 | `scripts/provenance_gate.py`；`provenance.json` 全 `real` |
| INV-4 | 每个字可回溯到 `page/half/box`；box 为 `[x0,y0,x1,y1]` @150dpi | 无法复核/重切 | `manifest-v264.json` + `provenance-detail-v264.json` |
| INV-5 | TTF 为 glyf 轮廓、UPM 1000、ascent 880 / descent −120；不嵌位图 | 渲染/兼容异常 | fontTools `head/hhea` + `font_qa` |
| INV-6 | 同一 mapping/geometry/bands/算法 sha + `SOURCE_DATE_EPOCH=1792713600` 应得到同一 font sha | 不可复现，发布证据失效 | `build_stats`/`build_recipe`；当前 font sha `9740e7aa…` |
| INV-7 | 全管线（不含 `scripts/_archive/` 冻结历史）参考字体只有 LXGW WenKai（OFL）；无专有/商业字体路径 | 许可风险 | `grep -R -e Songti -e SimSun -e Hiragino scripts --exclude-dir=_archive`（应为 0 命中）；`scripts/reffont.py` |
| INV-8 | 发布包 `SHA256SUMS` 覆盖全部非 SHA 文件；目录与 zip 一致；FINALIZE 可验 | 包不可签收 | `scripts/verify_release.py` |
| INV-9 | 版本唯一源为根 `VERSION`（SemVer，不带 `v`） | 版本漂移 | `cat VERSION`；治理 `audit_projects.py` |
| INV-10 | 源 PDF/`work/`/`release/`/zip 不入 git；无 >50MB 文件入库 | 仓库膨胀/不可 clone | `git ls-files` + `.gitignore` + pre-commit hook |

## 4. 格式版本

| 项 | 值 | 说明 |
|---|---|---|
| 文件编码 | UTF-8（JSON/Markdown） | 禁止 GBK 混用 |
| 时区 | `created_utc` 用 UTC；人类可读日期用 Asia/Shanghai | FINALIZE/发布记录 |
| 坐标 | `[x0,y0,x1,y1]` @150dpi，左上原点 | lattice/mapping/manifest 统一；300dpi 仅裁片内部 |
| 字体容器 | OpenType TTF / glyf，UPM 1000 | 字体格式主版本 1 |
| zip | 标准 zip（deflate）+ `SHA256SUMS` | 发布分发格式 |

| 对象 | 格式版本 | 版本字段位置 | 当前版本 | 升级规则 |
|---|---|---|---|---|
| TTF | `v1` | `head.fontRevision` / name table | `2.6.4` | 字形增补=次版本；家族/语义变更=主版本 |
| manifest/provenance/gate-report | JSON 结构随脚本；`version` 字段 | 顶层 `version` | `2.6.4` | 新增字段=兼容；删改语义=不兼容 |
| FINALIZE | `finalize_version` | 顶层 `finalize_version` | `1` | 任何不兼容字段变更必须升号并发工单 |
| 发布目录 | `KangXiKai-vX.Y.Z` | 目录名/zip 名 | `v2.6.4` | 目录布局变更=不兼容 |

**版本规则**：产品版本（`VERSION`）与格式版本解耦；`v1` 内兼容变更不得让消费方改代码；
不兼容变更必须升格式版本 + 发跨仓工单 + 保留旧版至少 3 个发布周期。

## 5. 兼容承诺

- **向后兼容**：新增真迹字形（字集只增不减，缺口不补假字）、JSON 新增字段、放宽校验 →
  允许，在 [CHANGELOG](./CHANGELOG.md) 标“兼容”。
- **不兼容**：删除/改名家族、删除字集、改变“字头=2×2 真迹”语义、删除 JSON 字段、改坐标口径、
  改发布包布局 → 升主版本 + 发跨仓工单 + 提前通知下游 + 提供迁移说明。
- **弃用流程**：旧发布包不重建、不回填；标记弃用后至少保留 3 个发布周期再删除文档入口。
- **禁止**：静默改行为/字段语义、候选进 `release/`、finalize 后改包、用生成字冒充真迹。
- **版本指针**：产品版本唯一源 [VERSION](./VERSION)；对外契约版本见第 4 节，两者不一致时以
  第 4 节为准并立即修展示副本。

## 6. 失败模式

| 失败场景 | 检测方式 | 对外表现 | 降级/补偿 | 负责方 |
|---|---|---|---|---|
| 任一闸 FAIL | `fast_gate`/`release_gate` 退出非 0 | 不生成/不发布包 | 修复后重跑；禁止改阈值绕过 | 本仓 |
| git 树脏 | `font_package` clean-tree 闸 | 拒绝打包 | 提交/清理后重跑 | 本仓 |
| 扫描 sidecar 不匹配 | `gate_binding` 校验 | 复用 FAIL | 重扫，不复用旧结果 | 本仓 |
| 输入缺失/行数不符 | 构建前校验 | 非零退出，无半成品 | 补齐输入；不静默跳过 | 本仓 |
| SHA/zip 不一致 | `verify_release` | 拒绝签收 | 重打包；finalize 后不得手改 | 本仓 |
| 专有字体被引用 | 代码审查 + grep 闸 | 阻断发布 | 改回 `scripts/reffont.py` | 本仓 |

**错误约定**：0=成功；非 0=失败（业务/闸/校验）；argparse 参数错误通常为 2。
日志写到 `work/lead/` 或命令指定目录；不得用 `| tail` 吞退出码（用 `scripts/jobrun.sh`）。

### 6.1 超时、重试与幂等

| 项 | 值 | 说明 |
|---|---|---|
| 超时阈值 | 单次构建/闸按 `docs/PIPELINE.md`；本契约不设网络超时 | 本仓为离线批处理 |
| 重试策略 | 不做自动重试；失败修因后重跑 | 避免掩盖 fail-closed |
| 幂等键 | 输入 sha + 算法 sha + cache_ver | 同键应得到同 font sha |
| 断点续跑 | 无通用断点；缓存命中可缩短构建 | 缓存键见 `build_stats.cache_ver` |

## 7. 样例

**最小构建/验证**：

```bash
# 构建（本机 work/ 输入；约 10.5 分钟全量）
FONT_BUILD_WORKERS=10 .venv/bin/python scripts/font_build.py \
  --mapping work/lead/mapping_block_v275.jsonl \
  --out work/font/build/KangXiKai-v2.6.4.ttf --version 2.6.4

# 发布包终验（只读；需要 release/ 与 zip）
.venv/bin/python scripts/verify_release.py \
  --dir release/KangXiKai-v2.6.4 \
  --zip release/KangXiKai-v2.6.4.zip \
  --finalize-json release/KangXiKai-v2.6.4.FINALIZE.json
```

**manifest 最小片段**：

```json
{
  "version": "2.6.4",
  "chars": {
    "㐜": {
      "page": "01_0029",
      "half": "R",
      "box": [1772.0, 1053.0, 1874.0, 1150.0],
      "label_source": "mapping"
    }
  }
}
```

**最小消费示例**：安装 `KangXiKai-Regular-v2.6.4.ttf`；按家族名 `KangXi Kai` 选字；
未覆盖字符由排版软件回退（本字体不含标点/拉丁/数字）。

## 8. 变更记录

| 版本 | 日期 | 变更 | 类型 | 工单/REQ | 消费方签收 |
|---|---|---|---|---|---|
| v2.6.4 | `2026-12-01` | 初始契约（W1 文档整改；固化输入/输出/不变量/失败模式） | 兼容 | W1 派发单 | 待签收 |
