# AGENTS.md — 给接手的 agent（康熙字典 楷书字体重建项目）

> 本文件是**入口约束**：先按顺序读文档，再动手。项目数据/过程知识在 `docs/` 与 `work/`，**不要凭聊天记录开工**。

## 0. 先读这几个文件（按顺序）

1. `HANDOVER.md` —— 当前状态/待办/坑/验证命令/下一步（先看“现在到哪了”）
2. `docs/README.md` —— 文档索引（先看它，按它给的顺序读）
3. `docs/LAYOUT.md` —— 原书版式、切分与选用规则（字头 2×2、pre-cut、D15/D20/D21/D22）
4. `docs/ARCHITECTURE.md` —— 项目架构 / 文件夹层级 / 依赖方向 / 新增文件放哪里
5. `docs/METHOD.md` —— 技术路线（可读版）
6. `docs/PROJECT-STATE.md` —— 30 秒现状、已知缺陷、如何独立审计
7. `docs/PIPELINE.md` —— 现行管线架构/原理/流程/参数/复现命令（唯一权威）
8. `docs/WORKFLOW.md` —— 流程纪律：候选/正式分层、变更集、闸分层、里程碑发版、7 张复核图
9. `docs/VERSION-HISTORY.md` —— 每版改了什么、探索 vs 修补
10. `docs/reference/WORK-MAP.md` —— `work/` 痕迹地图（**不能盲删**）
11. `docs/DECISIONS.md` —— 口径决策（唯一权威，D1–D23+更正注记）
12. `docs/GLOSSARY.md` —— 术语（冲突时以它为准）
13. `CHANGELOG.md` · `CONTRACTS.md` · `project.md` · `VERSION` —— 变更入口 / 发布契约 / 规格指针 / 版本唯一源

## 1. 硬性约束（违反即事故）

- **git 写操作**：**只禁 `pull`/`push`/`reset`/`checkout`/改历史**；本地 `add`/`commit` 允许（作者 `yiAgent` + `AI-Harness`/`AI-Model` trailer）；不要求 GitHub CLI，GitHub Desktop 可用；**pull 不是 commit 前置**（D-032/GIT-08）。存量治理轮次（review-1213 / review-1214 / review-1218）在业主授权下可在本地 `main` commit（不 push，D-033）；新编码任务默认 `feat/`/`fix/` 短分支。
- **禁止专有/商业字体作为依据**（含系统自带宋体/黑体）：全管线唯一参考字体 = **霞鹜文楷（LXGW WenKai，OFL）**，由 `scripts/reffont.py` 统一提供（默认 `work/font/_fonts/LXGWWenKai-Regular.ttf`，不随包分发）；任何脚本不得再新增专有字体路径。
- **不数孔洞/连通分量评判字形**（D21）：刻本为雕刻常断笔，孔洞缺失/连通分量偏多/碎片都是工艺特征，不是缺陷信号；字形质量由 pre-cut 几何 + `glyph_frame_gate`（线段几何）+ 内容/缺件闸承担。
- **并发上限**：同时最多 **10 个 worker**，总 CPU ≤ 2000%。多进程脚本必须设 `OMP_NUM_THREADS=MKL_NUM_THREADS=OPENBLAS_NUM_THREADS=1`，worker 内 `cv2.setNumThreads(1)`；启动后核对 CPU。默认 `FONT_BUILD_WORKERS=10`。
- **大文件不入库**：PDF、`work/`、模型、TTF 构建产物、zip 都在 `.gitignore`。
- **`work/` 不可盲删**：JSON/JSONL 是方法核心成果，一律保留；只清图片/数组/纯缓存（见 `docs/reference/WORK-CLEANUP.md`）。
- **字表口径**：headword-only（只收字头真迹，不收注文小字、不补假字形；D15）；字头 = **2×2 小字格块**。
- **版面排除**：版框/页边黑带/界行必须在**裁切阶段**排除（pre-cut），禁止「切进来再擦」（owner 明令）。
- **修复纪律**：一类问题一次修（类级）；**禁止单字补丁**；**禁止 restore/overlay 整字拷贝旧字形**（会把旧框线带回）。
- **代码布局（owner 2026-11-14）**：`scripts/` 顶层只放现行管线（31 个 .py，2026-12-18 复核；清单见 `docs/reference/SCRIPTS.md` §0.1.1）；一次性脚本从开始就放 `scripts/oneoff/`；数据 provenance 放 `scripts/provenance/`；`_archive/` 只冻结历史、不再作日常归档。禁止把一次性脚本放顶层或用完丢 archive。
- **数字来源**：任何写进文档/报告的数字必须来自闸输出或可复算命令；没有证据就写「待验证」。
- **发布口径**：候选不进 `release/`；只有**里程碑**才打正式包；正式包必须来自 **clean git tree**，SHA 覆盖 gate-report，finalize 后不再改包内文件。

## 2. 当前状态（2026-12-18，v2.6.4 已发布）

- **W1 整改（2026-12-01）**：根入口四件套（`HANDOVER`/`CHANGELOG`/`CONTRACTS`/`project.md`）+ `VERSION=2.6.4` + `.git` 12.23GiB→2.6MB 已落地；逐条证据见 `audit/r01/AUDIT-RECEIPT.md`；不改业务代码/数据。
- **review-1213 自审（2026-12-13）**：补 TST-05 冒烟入口 `scripts/check.sh`；刷新现行状态文档（PIPELINE/DATA/PROJECT-STATE/ARCHITECTURE/METHOD/LAYOUT/PLAN）与脚本清单；回执 `audit/review-1213/AUDIT-RECEIPT.md`；tag 非 annotated 与发布台账缺失登记为待业主项（不改已发布 tag）。
- **review-1214 自审（2026-12-14）**：自服务治理轮次（`project_selfcheck --run-tests --history` **PASS**）；对齐 Git 授权口径、HANDOVER 轮次与索引（audit/README、docs/README），类级修正现行文档的 v2.6.4 数字/指针漂移（DATA/LAYOUT/DECISIONS/BACKLOG/SCRIPTS/EXPERIMENTS）；回执 `audit/review-1214/AUDIT-RECEIPT.md`。不改业务代码/字体/数据/`release/`/tag，不改治理仓。
- **review-1218 自审（2026-12-18）**：自服务治理轮次（`project_selfcheck --run-tests --history` **PASS**）；刷新轮次指针（AGENTS/HANDOVER/README/docs README/audit README/CHANGELOG），类级修正现行文档计数/状态漂移（ARCHITECTURE/SCRIPTS 脚本数 31/33、release-evidence 5 版、WORK-MAP/VERSION-HISTORY 当前标记、PROJECT-STATE、PLAN-v2.6.3、EXPERIMENTS、WORKFLOW §11、CHANGELOG FINALIZE 指针、docs README 必读 6 个）；回执 `audit/review-1218/AUDIT-RECEIPT.md`。不改业务代码/字体/数据/`release/`/tag，不改治理仓。
- **v2.6.4 已发布（2026-11-15）**：`release/KangXiKai-v2.6.4/` + `.zip`；font sha `9740e7aa…`（17,006 字）；修正「字」mapping 选错源框（真字头 03_0007 L，非 prune）与古文异体标签 4 字（凔/濬/眞/䞯）；glyph_diff changed 5 / added 0 / removed 0；内容 0（基线 v2.6.3）、缺件 19/20、empty_assign 1,172、字形框线/框线逃逸 0；fast_gate 8/8 PASS。发布材料 `docs/releases/v2.6.4/`。
- **v2.6.3 已发布（2026-11-14，历史）**：font sha `2414847b…`；首包撤回/r1 重发；「字」归因已在 v2.6.4 更正为 mapping 选错源框（ERRATA E43），prune 不是根因。
- 历史基线：**v2.6.2 工程候选**（`work/font/build/KangXiKai-v2.6.2.ttf`，sha `a8bb87d9…`（owner 复核反馈修复 E37 后）；**fast_gate 8/8 PASS**）；**v2.6.2 正式包已出（2026-11-14）**：`release/KangXiKai-v2.6.2/` + `.zip`，font sha `a8bb87d9…`，finalize 17/17 PASS（zip sha 见 `release/RELEASE-INVENTORY.tsv`）；披露阈值：内容 35 / 缺件 165 / empty 1,173 / 框线 0。**v2.6.x = 2.6 系列补丁线**：下一批 **v2.6.5**（BF-61 1,764 框变化 + empty_assign；见 `docs/BACKLOG.md` §10），做不完的计划项顺延 v2.6.6…，不阻塞本系列发版。`release/` 现含 v2.5.8（重构前基线）、v2.6.1（过程版）、**v2.6.2 / v2.6.3 / v2.6.4（正式包）**。
- 字形 **17,006**（headword-only 真迹；v2.6.3 含新增 釕）；基本区 10,268/20,992 = **48.91%**；目标字表 10,268/16,567 = **61.98%**；缺口 **6,299**。
- 闸（v2.6.2 候选，历史）：font_qa **PASS**（同框 0）；字形级框线 **0 PASS**（E27 页级线条带）；内容 **18**（阈值 35）PASS——大部分归因为跨架构归一化差异（E31，非真实缺笔；待 D23 确认源墨保真度判据）；provenance PASS；页级几何 **bad_boxes 0** / empty_assign 1,173（唯一严格 FAIL，mapping 缺口）；源图框线 **0**、缺件 **165**（v2.6.2 已发布值；v2.6.3 T1 定位主因=扫描侧 precut fail-open（E40），修复后对 v2.6.2 字体重扫 **19 字/20 组件**；残余 prune/clean_ink/scan 见 E40）。
- **闸（v2.6.4 正式包）**：font_qa PASS（同框 0）；字形框线 0；框线逃逸 0；内容 0（基线 v2.6.3）；缺件 19 字/20 组件；empty_assign 1,172（披露）；finalize 19 步 PASS。数字来源：`release/KangXiKai-v2.6.4/FINALIZE.json` + `gate-report-v264.json`。
- 构建：`work/lead/mapping_block_v275.jsonl`（v274 留档）+ `work/lead/page_geometry.jsonl` + **自动缓存版本**（算法 sha8+几何 sha12）；全量重建约 10.5 分钟，缓存命中约 4 分钟（以实际输出为准）；17,006 cached（10 workers）。
- 隔离 9 字：刃/榍/法/紆/総/荹/仟/禦/絞。
- 进度：CS0 ✅（参考字体/QA 判据）→ **CS1-A ✅**（三闸 + 输入绑定 + 构建硬化；BF-01/09/12/43/45/46/48/50）→ **CS1-B ✅ 2026-11-12**（v2.6.2 全量重建 6m42s；同块修复后增量 3m50s；候选定版）→ **CS1.5 ✅**：同块清除（E23）→ **CS2 v1 ✅（E24 页级 mask 23→14）** → **CS2 v2 实验失败回退（E25/E26）** → **CS2 v3 ✅ 2026-11-13**：页级线条带（E27）清 14 处 → **CS2 v4 ✅**：strip_border_lines 摘除（D22/E29，线条带扩到 26 rect；glyph_frame 仍 0、内容 0 回归）→ **fast_gate 8/8 PASS**（候选 sha `f901c9d4…`，content 34/35）→ **CS2 v5 ✅**：quad 扩张（E30）bad_boxes 198→0、内容 34→32（候选 sha `852f3193…`）→ **CS3 v1 ✅**：扫描口径对齐（E32）+ 极细线 pre-cut（E33）→ **CS3 v2 ✅**：缺件扫描配准重写（E35/E36）→ **CS4 v1 ✅ 2026-11-13（E37，owner 复核 77 格）**：细线只删穿越块边界组件 + 线带解耦 + clean_ink 远碎片规则 → 字形框线 **0**、框线逃逸 **0**、内容 vs v2.5.8 **29→18**、缺件 **165**（E40：扫描侧 precut fail-open，修复后重扫 19/20）、候选 sha **`a8bb87d9…`**；发布材料（README/LICENSE/OFL/指标/已知债）已补齐；下一步：**v2.6.5 批**（BF-61 1,764 框变化 + empty_assign；D23 待 owner）→ 后续 patch 滚动 empty_assign/D23/硬条件；里程碑条件满足时把当时 patch 定为正式里程碑版（见 `docs/plans/PLAN-v2.6.3.md`）。

## 3. 最短验证命令

```bash
# 冒烟/锚点自检（TST-05；只读，<60 秒；期望 SMOKE PASS）
bash scripts/check.sh

# 字体 QA（v2.6.4 预期 PASS：同框 0；字形框线由 glyph_frame_gate 管）
.venv/bin/python scripts/font_qa.py --font work/font/build/KangXiKai-v2.6.4.ttf \
  --manifest work/font/build/manifest_v264.json --outdir /tmp/qa_now
# 快闸（缺基线参数即 FAIL；内容阈值本版为 0）
.venv/bin/python scripts/fast_gate.py --font work/font/build/KangXiKai-v2.6.4.ttf \
  --manifest work/font/build/manifest_v264.json --version 2.6.4 \
  --baseline work/font/build/KangXiKai-v2.6.3.ttf \
  --baseline-manifest work/font/build/manifest_v263.json --content-max-damaged 0
# 缓存命中重建（全量约 10.5 分钟；缓存命中约 4 分钟；以实际输出为准）
FONT_BUILD_WORKERS=10 .venv/bin/python scripts/font_build.py \
  --mapping work/lead/mapping_block_v275.jsonl --out /tmp/check.ttf --version 2.6.4
```

## 4. 发布流程（顺序固定，勿跳步）

```
改代码/数据 → 变更集 cs-*.jsonl → 脏集增量构建（或全量）→ 快闸 fast_gate
→ （里程碑前）全闸 release_gate（缺件/框线/内容/文档/SHA/zip）
→ 人工复核包（work/review/round-*/ 7 张图）→ owner 标 ✓/✗/?
→ 里程碑条件满足 → font_package（clean-tree 闸）→ release_gate finalize（SHA 覆盖报告）→ 冻结
```

发布前核对：`release/` 只放正式包；包内数字与 `docs/VERSION-HISTORY.md`/闸报告一致；`build_recipe.json` 记录 git commit/dirty/cache tag。

## 5. 文档约定

- `README.md`（发布包内）面向使用者；`docs/` 与 `AGENTS.md` 用简体中文。
- 根入口文档：`HANDOVER.md`（状态/待办/坑/验证）、`CHANGELOG.md`（DOC-05 唯一入口）、`CONTRACTS.md`（发布包契约）、`project.md`（规格指针）、`VERSION`（版本唯一源）；改动后同步 `docs/README.md` 地图。
- 表格只对**数字/判定**加粗；正文不用 emoji；结论直接写。
- 每出一个候选/正式版：必须追加 `docs/VERSION-HISTORY.md` 一行 + `CHANGELOG.md` 一行 + `work/changesets/cs-*.jsonl` + `work/lead/version-artifacts-v<ver>.jsonl`（见 WORKFLOW §10bis）。
- **版本唯一源**：根 `VERSION`（SemVer，不带 `v`）；README/文档里的版本号是展示副本，发现不一致以 `VERSION` 为准并修展示副本。
- **版本策略（owner 2026-11-14）**：v2.6.x = 2.6 系列补丁线，修复随 v2.6.3/v2.6.4… 发布；计划项未完成顺延到下一个 patch，不阻塞本系列发版；v2.7.0 仅用于 GAN/带状扫掠等结构性新增。
- 历史审计在看 `audit/_history/`（不改写）；现行审计只看 `audit/` 顶层；W1 回执在 `audit/r01/AUDIT-RECEIPT.md`。

## 6. 常见坑（我们踩过的，别再踩）

1. **框线「切后擦」必回归**：线进入二值图后只能靠形状启发式补救，漏擦/误擦反复（嗃/勤）。只用 pre-cut。
2. **restore/overlay 整字拷贝**：把旧架构字形（含框线）带回，造成双真源。已删除，禁止恢复。
3. **门禁盲区**：v2.6.0 字形带框线却 9/9 PASS——因为闸只扫源图不扫输出字形。必须补字形级闸。
4. **单字打补丁**：每修一次就写回修复列表 → 版本发完即失效；必须类级 + 回写 mapping。
5. **`| tail` 吞退出码**：后台任务失败却显示成功。用 `scripts/jobrun.sh`（pipefail + status 标记 + EXIT 行）。
6. **未提交代码就打包**：hash 不可复现。`font_package` 已有 clean-tree 闸。
7. **finalize 后改包**：SHA/zip 立刻失效。定稿→冻结，冻结后不改。
8. **扫描结果不复用**：字体没变却重跑 25 分钟全库扫描。快/全闸分离 + 按字体 SHA 缓存。
9. **缺件 19 字/20 组件、empty_assign 1,172 不是零**：不要写成「已清零」；v2.6.4 内容 0 是相对基线 v2.6.3 的口径（累计 vs v2.5.8=17 单列披露）；旧口径数字（18/165/1,173 等）不可直接引用（E37/E40）。
10. **会话失忆**：不要从聊天记录开工；先读 §0 文档。
11. **`.git` 体积失控**：历史里提交/删除大 PDF 会留下 unreachable blob（本仓曾 12.23 GiB）；只跑 `git gc` 不降，需先备份 `.git` 再 `git reflog expire --expire=now --all` + `git gc --prune=now`（见 `audit/r01/AUDIT-RECEIPT.md` X-9）。
12. **版本号/文档数字漂移**：以根 `VERSION` 与当前发布包 `FINALIZE.json` 为准；旧文档数字不可直接引用（口径已改）。

## 7. Git 提交规范（GIT-12）

- 头部 `<type>(<scope>): <中文 subject≤30字>`；type ∈ `feat/fix/docs/refactor/test/chore/perf/build/release/revert`；scope 小写。
- body 必填场景：涉及 `VERSION`、`CONTRACTS.md`、数据/产物/模型/迁移，或一个 commit 跨多类；写清**问题ID、原因、影响、验证命令**。
- 一个逻辑批次一个 commit；不得 `amend`/`rebase`/`force push`/重写历史；不得 push 保护分支。
- 示例：`docs(w1): 补根入口四件套与版本源`；body 列 `M-P1-1 M-P1-2 ...` 与验证命令。
- 本仓已装 commit-msg + pre-commit hook：`bash /Users/wainshine/newAI/yiAgent/scripts/install_hooks.sh /Users/wainshine/newAI/kangxizidian`；hook 不替代人工 review。
- 本地 `main` commit 仅限业主授权的存量治理轮次（review-1213 / review-1214 / review-1218，D-033）；新编码任务默认 `feat/`/`fix/` 短分支；禁 `push`/`tag`/合 `main`（GIT-08）；本地提交不要求 pull/GitHub CLI（D-032）。
