# 变更日志（CHANGELOG）

> 归属：主会话｜格式：<https://keepachangelog.com/zh-CN/1.1.0/>｜版本语义：[SemVer](https://semver.org/lang/zh-CN/)
> 版本唯一源：[`VERSION`](./VERSION)（当前 `2.6.4`）；本文件不定义当前版本，只记**用户/下游可感知**的变化。
> 逐版完整历史（含探索/失败实验）见 [`docs/VERSION-HISTORY.md`](./docs/VERSION-HISTORY.md)；
> 发版时本文件与 `VERSION-HISTORY.md` 同批追加（[docs/WORKFLOW.md](./docs/WORKFLOW.md) §10bis）。

## [未发布]

### 变更

- 新增根入口文档 `HANDOVER.md`、`CHANGELOG.md`、`CONTRACTS.md`、`project.md` 与版本唯一源 `VERSION`；补 `.gitignore` 凭据规则；W1 非代码整改，不改字体/数据（验证：`python3 ../yiAgent/scripts/audit_projects.py --projects kangxizidian`）。
- review-1214 自审治理（2026-12-14）：AGENTS Git 授权口径补 review-1214、HANDOVER 轮次/基线/验证刷新；`audit/README` 与 `docs/README` 收录 review-1214 回执并修正 `_history/` 文件数（50→51）；类级清理现行文档 v2.6.4 数字/指针旧口径（DATA/LAYOUT/DECISIONS/BACKLOG/SCRIPTS/EXPERIMENTS/AGENTS）；仅文档/规则文本，不改字体/数据/发布包/业务代码（验证：`bash scripts/check.sh`；`python3 ../yiAgent/scripts/project_selfcheck.py --project kangxizidian --run-tests --history --json`）。
- review-1218 自审治理（2026-12-18）：刷新当前轮次指针（AGENTS/HANDOVER/README/docs README/audit README）与 Git 授权名单；类级修正现行文档漂移（ARCHITECTURE/SCRIPTS/oneoff README 的 31/33 脚本计数与清单、release-evidence 5 版、WORK-MAP/VERSION-HISTORY 当前版本与缓存标记、PROJECT-STATE 旧状态、PLAN-v2.6.3 的 r1 SHA/6,299、EXPERIMENTS E1–E44/22 变更集、CHANGELOG v2.6.2 FINALIZE 指针、WORKFLOW §11 历史标注、docs README 必读 6 个）；仅文档/规则/索引与回执，不改字体/数据/发布包/业务代码（验证：`bash scripts/check.sh`；`python3 ../yiAgent/scripts/project_selfcheck.py --project kangxizidian --run-tests --history --json`）。

## [2.6.4] - 2026-11-15

### 修复

- 修正「字」mapping 选错源框（真字头 `03_0007 L`，非 prune）与古文异体标签 4 字（凔/濬/眞/䞯）；证据/工程硬化；glyph_diff changed 5 / added 0 / removed 0（验证：`scripts/glyph_diff.py`；详见 [`docs/releases/v2.6.4/RELEASE.md`](./docs/releases/v2.6.4/RELEASE.md)）。

## [2.6.3] - 2026-11-14

### 修复

- BF-54 基本区 5 字重定位 + 旧釘框改标 釕（字集 17,006）；BF-06 扫描侧 `precut_masks` fail-open 修复（缺件披露 165 → 19 字/20 组件）；r1 修「而」框边角料（font sha `2414847b…`；验证：包内 `gate-report`；详见 [`docs/VERSION-HISTORY.md`](./docs/VERSION-HISTORY.md)）。

## [2.6.2] - 2026-11-14

### 修复

- E37 框线/内容修复后的正式包：字形框线 0、框线逃逸 0、内容 18/35、缺件 165、empty_assign 1,173 均按当期口径披露（font sha `a8bb87d9…`；验证：`release/KangXiKai-v2.6.2/gate-report-v262.json`、`release/RELEASE-INVENTORY.tsv`）。

---

## 约定与指针

| 主题 | 位置 |
|---|---|
| 版本号怎么定（SemVer / 2.6 补丁线） | [docs/WORKFLOW.md](./docs/WORKFLOW.md) §10 |
| 发版流程与签字门禁 | [docs/WORKFLOW.md](./docs/WORKFLOW.md) §7–§8 |
| 设计与口径取舍（不属于变更日志） | [docs/DECISIONS.md](./docs/DECISIONS.md) |
| 规格变化（目标/架构/接口） | [project.md](./project.md)「变更记录」 |
| 已知债与覆盖披露 | [docs/releases/v2.6.4/KNOWN-DEBTS.md](./docs/releases/v2.6.4/KNOWN-DEBTS.md) |
