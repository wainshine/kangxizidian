# 康熙楷 KangXi Kai · 项目规格（project.md）

> 文档ID：`KX-PROJ-001`｜状态：生效 v2.6.4｜归属：主会话｜生效：`2026-12-01`
> 关联：[README](./README.md)、[HANDOVER](./HANDOVER.md)、[CHANGELOG](./CHANGELOG.md)、
> [CONTRACTS](./CONTRACTS.md)、[DECISIONS](./docs/DECISIONS.md)
> 本文件只做目标/口径收敛与指针，不复制管线正文；规格细节以链接文档为准。

## 1. 一句话

从《康熙字典》康熙五十五年内府刊本（1716）扫描件重建 **headword-only** 楷书字体：
只收 2×2 字头格块的真迹，不补假字形、不收注文小字，每字形可回溯到册/页/半版/框。

## 2. 目标与非目标

- **目标**：可安装、可再分发的 CJK 楷书字体（TTF/glyf，UPM 1000）；当前正式版 2.6.4，
  唯一版本源 [VERSION](./VERSION)，字集 **17,006**（截至 2026-11-15 发布包）。
- **非目标**：全字库覆盖（缺口 6,299 不补假字）；标点/拉丁/数字；生成式字形
  （GAN/带状扫掠另立 v2.7.0 计划，不属于 2.6 补丁线）。
- **硬约束**：只收字头真迹（D15）；2×2 格块；pre-cut 排除版面（D22）；参考字体唯一 =
  霞鹜文楷 OFL（D21）；候选不进 `release/`。

## 3. 架构与管线（指针）

| 主题 | 权威文档 |
|---|---|
| 架构、文件夹层级、新增文件放哪 | [docs/ARCHITECTURE.md](./docs/ARCHITECTURE.md) |
| 管线参数、命令、失败模式（唯一权威） | [docs/PIPELINE.md](./docs/PIPELINE.md) |
| 原书版式、2×2 字头、pre-cut、D15/D20–D22 | [docs/LAYOUT.md](./docs/LAYOUT.md) |
| 候选/正式分层、闸、里程碑发版纪律 | [docs/WORKFLOW.md](./docs/WORKFLOW.md) |
| 数据来源、许可、校验和 | [docs/DATA.md](./docs/DATA.md) |
| 口径决策（D1–D23+更正） | [docs/DECISIONS.md](./docs/DECISIONS.md) |
| 唯一待办清单 | [docs/BACKLOG.md](./docs/BACKLOG.md) |

## 4. 输入与产物

- **输入**（不入库，见 `.gitignore`）：14 册扫描 PDF（3,869 页）；`work/lead/mapping_block_v275.jsonl`；
  `work/lead/page_geometry.jsonl`；`work/lead/page_line_bands.json`；霞鹜文楷 OFL 参考字体。
- **产物**：`release/KangXiKai-v2.6.4/` + `.zip`（发布包，不入库）；字体 sha
  `9740e7aa519873273ccea2d9d021b0a67490cb19f0c9f7195e0ee3c726487214`；finalize 19 步 PASS。
- **契约**：输入/输出/不变量/失败模式见 [CONTRACTS.md](./CONTRACTS.md)。

## 5. 成功判据

- `font_qa` PASS（同框 0）；`glyph_frame_gate` 0；`scan_frame_escape` 0；
  `content_loss_gate` 0（基线 v2.6.3）；`verify_release` PASS。
- 缺件 19 字/20 组件、empty_assign 1,172 为**披露已知债**，不得写成“已清零”。
- 具体命令、阈值与复用绑定见 [HANDOVER](./HANDOVER.md) §4 与 [docs/PIPELINE.md](./docs/PIPELINE.md)。

## 6. 变更记录

| 版本 | 日期 | 变更 | 影响面 |
|---|---|---|---|
| 2.6.4 | 2026-11-15 | 「字」mapping 选错源框修正 + 古文异体标签 4 字；证据/工程硬化 | 字形/证据 |
| 2.6.3 | 2026-11-14 | BF-54 标签重定位 + BF-06 扫描修复；r1 修「而」框边角料 | 字形/覆盖 |
| 2.6.2 | 2026-11-14 | E37 框线/内容修复后的正式包（首个 2.6 系列正式包） | 字形/闸 |

> 规格变化才记本表；实现细节与逐版完整变更见 [docs/VERSION-HISTORY.md](./docs/VERSION-HISTORY.md)
> 与 [CHANGELOG.md](./CHANGELOG.md)。
