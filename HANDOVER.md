# 康熙楷 KangXi Kai 交接文档（HANDOVER）

> 文档ID：`KX-HO-001`｜状态：生效｜归属：主会话｜生效：`2026-12-14`
> 更新：`2026-12-14 21:08`｜更新者：DSH 编码会话（lead；review-1214 自审/自修/自验 + 差异核对）｜session_type：自审
> session-id：`dsh-review-1214-20261214`｜goal：review-1214 自审 → 自修 → 自验（yiAgent 规范带入；轮次/索引/现行数字对齐）
> audit-round：`review-1214`｜audit-baseline：`audit/review-1213/AUDIT-RECEIPT.md`（上一轮回执；本轮开工 HEAD `3ee794d`）
> known_gaps：D23 内容判据待 owner；empty_assign 1,172；缺件 19 字/20 组件；隔离 9 字；100 字签核；09–11/13 卷锚点；DATA 许可细节；tag v2.6.2/3/4 非 annotated（待业主）；`registry/releases.yaml` 未登记 v2.6.4（治理侧只读）；v2.6.4 发布记录冻结缺三件套（待业主）
> 关联：[README](./README.md)、[project.md](./project.md)、[CHANGELOG](./CHANGELOG.md)、[CONTRACTS](./CONTRACTS.md)、[AGENTS](./AGENTS.md)、[review-1214 回执](./audit/review-1214/AUDIT-RECEIPT.md)、[review-1213 回执](./audit/review-1213/AUDIT-RECEIPT.md)、[W1 回执](./audit/r01/AUDIT-RECEIPT.md)

## 1. 状态快照

| 项 | 值 |
|---|---|
| 当前版本 | `2.6.4`（唯一源：[`VERSION`](./VERSION)；SemVer，不带 `v`） |
| Git 分支 / HEAD | `main` / 本文件所在提交（review-1214 自审整改提交；以 `git log -1` 为准） |
| 未提交改动 | 无（交付回执时 `git status --porcelain` 为空） |
| 版本域 | 产品版本（字体发布） |
| 最近一次验证 | review-1214 自审（`2026-12-14`）：`project_selfcheck --project kangxizidian --history --run-tests` **PASS**（audit/handover/drift/secrets/test-gate/evidence-dir 全 0）；`check_links` **0 断链**；`check_secrets --history` **0 未处置风险**（18 个 >1MB 文本盲区如实登记）；`check_boundary --all` **新增 0**（基线 70，含本仓 2 条历史 COD-11）；冒烟 `bash scripts/check.sh` **SMOKE PASS**；`verify_release` **PASS**（38 files，zip sha `82dc5b…`）；`check_release` **1 阻断 + 4 条警告**（tag 类型/发布记录，待业主，未掩盖）；交付收口与差异核对提交（含本回执与 HANDOVER）复跑 `project_selfcheck --history --run-tests` **PASS**（dirty=false、audit_projects issues=0）；`check_links` **222 Markdown / 103 链接 0 断链** |
| 已知失败/报错 | 无运行失败；未闭环项：tag v2.6.2/3/4 为 lightweight（VER-12，待业主）、`registry/releases.yaml` 无本仓条目（治理侧只读）、v2.6.4 发布记录缺 SHA256SUMS/回滚/校验段（已冻结，待业主） |
| 后台任务 | 无 |
| 环境状态 | `.venv` 就绪；`work/` 输入约 41 GB 在本机；`康熙字典/` PDF 约 12 GB 不入库；`.git` 约 2.6 MB |

**未提交改动明细**：无。

**最近完成的事**（最多 5 条，按时间倒序）：

1. review-1214 自审整改：AGENTS Git 授权口径与状态、HANDOVER 五段、`audit/README` 与 `docs/README` 索引、CHANGELOG 留痕；`audit/README` 的 `_history/` 文件数按实测由 50 修正为 51；2026-12-14 差异核对（docs/14 §14.3.1 步骤 6）补 README「测试与验证」本轮声明与 docs/README 本轮标注（`dfa36dc`）。
2. 现行文档 v2.6.4 数字/指针漂移类级修正：DATA（当前发布 v2.4.5/17,121/6,219 → v2.6.4/17,006/6,299）、LAYOUT（当前基线/覆盖/缺口/空指派）、DECISIONS D23 更正注记、BACKLOG（BF-11/BF-05/BF-34/BF-41 与文首当前口径）、SCRIPTS（6,298→6,299）、EXPERIMENTS（当前数字入口 → v2.6.4 包）。
3. 自检与回归：`project_selfcheck --history --run-tests` PASS；`check.sh` SMOKE PASS；`check_links` 0 断链；`verify_release` PASS（38 files，zip sha `82dc5b…`）；31 个顶层脚本编译 0 错；交付收口提交复跑 clean（dirty=false）。
4. 复核未闭环项保持未动：tag v2.6.2/3/4 为 lightweight（VER-12）、`registry/releases.yaml` 无本仓条目、v2.6.4 发布记录冻结缺三件套（待业主/治理侧）；不移动/删除 tag、不改冻结目录。
5. 证据目录按 D-031 复核：`audit/_history/`（51 文件）与 `audit/release-evidence/`（10 文件）为历史目录，保留不删、不新增；`project_selfcheck` 的 `audit_evidence_dir` PASS（无 `evidence/` 目录）。

## 2. 待办

| 优先级 | 事项 | 下一步动作（可直接执行） | 验收标准 | 阻塞/依赖 |
|---|---|---|---|---|
| P0 | 无（v2.6.4 已发布；本轮不动业务代码/数据） | 保持 `release/KangXiKai-v2.6.4/` 冻结 | `git status --porcelain` 为空 | 无 |
| P1 | **tag v2.6.2/3/4 均为 lightweight，非 annotated（VER-12；`check_release` 阻断）** | 由 owner 按 review-1213 回执 §7.2 / review-1214 回执 §4 书面选择：A 保持不动、下一版用 annotated（建议）；B 批准回溯重修（GIT-06 备份/影响面/回滚）；C 书面例外。**本轮不移动/删除任何 tag** | 决策留痕；下一 tag `git cat-file -t v2.6.5` = `tag` | owner 书面决定 |
| P1 | D23 内容判据待 owner | 读 `docs/DECISIONS.md` 的 D23 提案 + `work/lead/content-aspect-analysis-v262.json`，让 owner 在「源墨保真度」与「维持 v2.5.8 差异披露」间书面选择；结果写回 `docs/DECISIONS.md` | D23 状态从“提案”改为“生效/否决”，本表本行结算 | owner 书面决定 |
| P2 | **review-1214 自审回执待治理侧只读抽检/L2** | 回执已落盘 `audit/review-1214/AUDIT-RECEIPT.md`；L2 由治理侧另开（不代签） | 治理侧抽检/复验结论（自审不替代 L2） | 治理侧 |
| P2 | empty_assign 1,172（vol 01–12 668 / vol 00+13 504；含 40 无 lattice） | 先核 `01_0006 L`（发布包 KNOWN-DEBTS 已确认该页是目录/标题页，其“一”不是字头，勿再当缺口）→ CS3-A 对 668 个半版重跑检测/映射 | empty_assign 下降并披露；不补假字 | 00/13 卷口径待 owner |
| P2 | BF-61 mapping 生成器代码已修、未应用（1,764 框变化） | 先 dry-run 对账 + role 审计；**在 D23/role 结论前禁止全量重生成 mapping**（`docs/LAYOUT.md` §2.1） | 非预期改动=0、越界=0 后再应用 | D23/role 审计 |
| P2 | **发布台账/签字记录缺失**：`registry/releases.yaml` 无 kangxizidian 条目；`docs/releases/v2.6.4/` 无 SHA256SUMS/回滚/校验段 | 按 review-1213 回执 §7.2 / review-1214 回执 §4 交 owner：确认 v2.6.4 签字后由治理侧补登记（REL-01/REL-03）；v2.6.4 已冻结不补写，v2.6.5 发版前按 REL-01 三件套准备 | owner/治理侧口径；下一版三件套齐全 | owner / 治理侧 |
| P2 | BF-54 扩展区 6 字 defer（䬩/䃧/𣟴/𧂁/𧔁/𧖤） | 按 owner defer 保持披露；下一版逐字结论 | 逐字有结论并写入 known-debt | owner |
| P2 | 发版同批追加 CHANGELOG | 按 `docs/WORKFLOW.md` §10bis：每版在 `CHANGELOG.md` 追加一行摘要 | 每个正式/候选版本有对应条目 | 无 |
| P3 | docs 文档头 META-02（治理口径） | 治理仓 `audit_projects.py` 对业务仓跳过 META-02；若治理改口径，再单开 >20 文件批次 | 治理口径确认后再做 | 治理仓 |

## 3. 决策与坑

> 只记会改变下一步的决策和会重复踩的坑；完整口径见 `docs/DECISIONS.md`。

### 3.1 最近决策

| ID | 决策 | 原因 | 记录位置 |
|---|---|---|---|
| D15 | 只收字头真迹，不收注文小字、不补假字形 | 项目定义；避免“覆盖”变造假 | [`docs/DECISIONS.md`](./docs/DECISIONS.md) |
| D21 | 参考字体唯一 = 霞鹜文楷（OFL）；不数孔洞评判字形 | 许可与刻本工艺特征 | [`docs/DECISIONS.md`](./docs/DECISIONS.md) |
| D22 | 版面排除在裁切阶段（pre-cut）；`strip_border_lines` 已摘除 | 切后擦必回归（E27/E29） | [`docs/DECISIONS.md`](./docs/DECISIONS.md) |
| D23 | 内容判据提案：改「源墨保真度」 | 旧字形差异多为跨架构归一化（E31） | [`docs/DECISIONS.md`](./docs/DECISIONS.md)（提案，待 owner） |
| D-031 | 证据内嵌报告 §8/§5，不新建 `audit/rNN/evidence/`；历史 evidence 目录保留不删 | 业主禁令与历史可追溯 | 治理仓 `DECISIONS.md` + 回执 §7 |
| D-032 | Git 边界：只禁 pull/push/reset/checkout/改历史；本地 add/commit 允许（`yiAgent` + trailers）；不要求 GitHub CLI，pull 不是 commit 前置 | 业主澄清 | 本文件 + [`AGENTS.md`](./AGENTS.md) §1/§7 |
| D-033 | review-1213 业主授权下可在本地 `main` commit（不 push）；新编码任务默认 `feat/`/`fix/` 短分支；分支策略不追溯改写历史 | 存量整改实际做法 | 本文件 + [`AGENTS.md`](./AGENTS.md) §7 |
| 2026-12-14 | 历史 tag 不移动/删除；发布台账与冻结发布记录的三项决策交 owner（回执 §7.2），本轮不自行动作 | VER-14/GIT-06/REL-01 与只读边界 | [`audit/review-1213/AUDIT-RECEIPT.md`](./audit/review-1213/AUDIT-RECEIPT.md) §7 |
| 2026-12-14 | review-1214 存量治理自审轮次在本地 `main` commit（不 push；D-033 同口径）；只改文档/规则/索引与回执，不改业务代码/字体/数据/`release/`/tag/治理仓 | 自服务治理边界 | [`audit/review-1214/AUDIT-RECEIPT.md`](./audit/review-1214/AUDIT-RECEIPT.md) |
| 2026-12-13 | 已发布 tag 不擅自移动/删除；tag 类型与发布台账问题登记待 owner | 破坏性操作必须书面同意；回执只披露不代签 | 本文件 §2 + 回执 §4 |
| 2026-12-01 | 版本唯一源改为根 `VERSION`；根入口四件套 + 契约落地 | W1 派发单 M-P2-3/E-P2-06；DOC-05 唯一入口 | 本文件 + [`CHANGELOG.md`](./CHANGELOG.md) + [`CONTRACTS.md`](./CONTRACTS.md) |

### 3.2 坑（隐性知识，最重要）

| 症状 | 触发条件 | 原因 | 规避/解决 | 状态 |
|---|---|---|---|---|
| 看到 `check_release` 阻断就想重建 tag | tag 是 lightweight，想快速过 VER-12 | 已发布 tag 受 VER-14/GIT-06 保护；重建会改变发布证据，需业主书面同意+备份 | 保持不动；下一版用 `git tag -a`；回溯走 GIT-06 | 待业主 |
| 把 `check_secrets --history` 的“0 风险”当全量结论 | 历史有 18 个 >1024KB 文本未扫（脚本单文件上限） | 大文件盲区已登记 security 复盘 | 不写“已清零”；需要全量时用专项工具或业主批准，不擅自 `--exclude` 掩盖 | 已知盲区 |
| `check_release.py --repo kangxizidian` 报路径不存在 | 在治理仓根执行、传项目名 | `--repo` 收的是仓库路径，不是注册表项目名 | 传绝对路径：`--repo /Users/wainshine/newAI/kangxizidian` | 已规避 |
| `check_handover` 报“残留模板占位符” | 文档里用尖括号包裹 repo/ver 之类的占位 | 检查脚本把尖括号当未替换占位符 | 写实际路径/版本；不要用尖括号占位 | 已修（2026-12-13） |
| 冒烟误判 `FINALIZE.sha_final_ok` 失败 | 读包内 `FINALIZE.json` | 包内是 `record_scope=in-package` 凭证，自证字段（`sha_final_ok`/`zip_ok`）只在包外 detached 记录里 | 自证读 `release/KangXiKai-v2.6.4.FINALIZE.json`（包外 detached）；包内只校验版本/字体 sha/包内标记 | 已修（`scripts/check.sh`） |
| `.git` 12 GB，clone/备份极慢 | 仓库长期提交/删除大 PDF | 20 个 unreachable blob（12.23 GiB）只被 reflog 里的 4 个旧提交引用 | 先备份 `.git`，再 `git reflog expire --expire=now --all` + `git gc --prune=now`；证据见 [`audit/r01/AUDIT-RECEIPT.md`](./audit/r01/AUDIT-RECEIPT.md) §3 X-9 | 已修 |
| `install_hooks.sh kangxizidian` 相对路径报 `cd: yiAgent/scripts` | 在 `newAI` 根执行 | 脚本先切到目标仓再解析自身相对路径 | 用绝对路径：`bash /Users/wainshine/newAI/yiAgent/scripts/install_hooks.sh /Users/wainshine/newAI/kangxizidian`；已登记治理仓 bug | 规避中 |
| README/文档版本号与 `VERSION` 漂移 | 手写版本展示副本 | 之前无唯一源 | 以 [`VERSION`](./VERSION) 为准；发版同批改展示副本；`scripts/check.sh` 会拦 | 规避中 |
| 新 clone 看不到 `release/`、`work/` | 正常 clone | `.gitignore` 有意排除大文件/产物 | 从发布 zip 或备份取；禁止 `git add -f` | 规避中 |
| 旧文档数字与当前不一致 | 引用历史审计/旧 PROJECT-STATE | 口径已改（E31/E37/E40） | 只用当前 `release/KangXiKai-v2.6.4/FINALIZE.json` + `gate-report-v264`；旧值标时点 | 规避中 |
| 同一「当前」数字在多份现行文档复述，版本发布后局部刷新而漂移 | 只改 PIPELINE/AGENTS 等主文档，未全扫 DATA/LAYOUT/BACKLOG/SCRIPTS/EXPERIMENTS | 文档宣称与产物不一致（红线 6）；review-1214 实测残留 v2.4.5/v2.6.2 口径与 6,298/6,300/1,173/18/35 | 以 `release/KangXiKai-v2.6.4/coverage-detail-v264.json` 与 `docs/PIPELINE.md` §7 为准整批同步；`grep -rn "当前发布\|当前.*基线\|18/35\|1,173\|6,298\|6,300" docs AGENTS.md` 复查；手写文件数（`_history/` 50→51）用 `find ... \| wc -l` 核 | 已修（review-1214） |
| 后台任务失败却显示成功 | 命令接 `| tail` | shell 返回最后一段状态 | 用 `scripts/jobrun.sh`（pipefail + EXIT 行）或 `set -o pipefail` | 规避中 |

## 4. 验证命令

```bash
# 1) 冒烟/锚点自检（TST-05；只读、零网络、<60 秒；期望 SMOKE PASS）
bash scripts/check.sh

# 2) 项目自服务自检（治理仓只读；加 --history 含历史密钥扫描）
cd /Users/wainshine/newAI/yiAgent
python3 scripts/project_selfcheck.py --project kangxizidian --json
python3 scripts/project_selfcheck.py --project kangxizidian --history --json

# 3) 历史凭据扫描（只读；0 未处置风险；注意 >1024KB 文本盲区）
python3 scripts/check_secrets.py --path /Users/wainshine/newAI/kangxizidian --history --fail-on high

# 4) 发版就绪（只读；1 阻断=tag 非 annotated；4 条警告=tag 不在 HEAD（正常）+ 3 项发布记录）
python3 scripts/check_release.py --repo /Users/wainshine/newAI/kangxizidian

# 5) v2.6.4 发布包终验（只读；约 1–2 分钟）
cd /Users/wainshine/newAI/kangxizidian
.venv/bin/python scripts/verify_release.py \
  --dir release/KangXiKai-v2.6.4 --zip release/KangXiKai-v2.6.4.zip \
  --finalize-json release/KangXiKai-v2.6.4.FINALIZE.json

# 6) 文档断链 / 证据目录 / 工作区
python3 /Users/wainshine/newAI/yiAgent/scripts/check_links.py --root /Users/wainshine/newAI/kangxizidian
find /Users/wainshine/newAI/kangxizidian/audit -type d -name evidence
git status --porcelain

# 7) 治理边界（只读；基线 70，新增应为 0）
cd /Users/wainshine/newAI/yiAgent
python3 scripts/check_boundary.py --all --baseline registry/boundary-baseline.json
```

| 验证项 | 命令 | 期望结果 | 上次结果 |
|---|---|---|---|
| 冒烟 | `bash scripts/check.sh` | `SMOKE PASS`，退出 0 | `2026-12-14` 通过（<0.1s） |
| 项目自检 | `project_selfcheck.py --project kangxizidian --history --run-tests --json` | `result: PASS`（6 项检查） | `2026-12-14` 通过（audit_evidence_dir 无 evidence/） |
| 历史密钥 | `check_secrets.py --path /Users/wainshine/newAI/kangxizidian --history --fail-on high` | 0 未处置风险 | `2026-12-14` 通过（522 文本；18 个大文件盲区已登记） |
| 发版就绪 | `check_release.py --repo /Users/wainshine/newAI/kangxizidian` | 已知项：1 阻断（tag 类型）+ 4 条警告（tag 不在 HEAD 属正常 + 3 项冻结记录）；其余 0 | `2026-12-14` 如实记录（待业主，见 review-1214 回执 §4） |
| 发布包终验 | `verify_release.py --dir ... --zip ...` | 退出 0，SHA/zip/FINALIZE 一致 | `2026-12-14` 通过（`VERIFY PASS`，38 files，zip sha `82dc5b…`） |
| 文档断链 | `check_links.py --root /Users/wainshine/newAI/kangxizidian` | 0 断链 | `2026-12-14` 通过（具体计数见 review-1214 回执 §3） |
| 治理边界 | `check_boundary.py --all --baseline registry/boundary-baseline.json` | 新增 0（基线 70 项） | `2026-12-14` 通过（新增 0 / 已修复 0；本仓 2 条历史 COD-11 在基线） |
| 工作区 | `git status --porcelain` | 空 | `2026-12-14` 交付前复核 |

> 本会话未重跑 `font_build`/`fast_gate`/`release_gate`（不动业务代码/数据）；发布包仍为 2026-11-15 finalize 的 v2.6.4。
> 若要复核字形数字，按 `docs/PROJECT-STATE.md` §5 跑 `font_qa`/`fast_gate`，不要复用旧扫描（sidecar 会 fail-closed）。

## 5. 下一步第一个动作

**动作**：把三项发布凭证交 owner 书面裁定——① tag v2.6.2/3/4 lightweight（建议保持不动、下一版用 annotated）；② `registry/releases.yaml` 补登 v2.6.4（需 owner 确认签字，治理侧执行）；③ v2.6.4 冻结发布记录是否勘误或只留 v2.6.5 修正。同批确认 D23 内容判据（源墨保真度 vs 维持 v2.5.8 差异披露）。逐项证据见 review-1214 回执 §4 与 review-1213 回执 §7.2。

**为什么是它**：review-1214 只做自审/文档对齐，未新增业务改动；这些仍是唯一剩余的 P1/P2 未闭环项，且都只能由 owner/治理侧决定；不裁定就会在下一版重复“发布凭证缺失”。

**做完后的预期状态**：回执 §7.2 三项有书面口径；HANDOVER §2 对应行结算；v2.6.5 发版前能按 REL-01 三件套与 annotated tag 执行。

**如果做不下去**：先跑 §4 的冒烟 + `project_selfcheck` + `git status --porcelain` 收集事实；**不要**移动/重建已发布 tag，**不要**改 `release/KangXiKai-v2.6.4/` 或治理仓 `registry/`。

---

## 交接自检（结束会话前逐项确认）

- [x] 第 1 节时间、版本、分支、验证结果是本次真实运行结果（见 [`audit/review-1214/AUDIT-RECEIPT.md`](./audit/review-1214/AUDIT-RECEIPT.md) §3）。
- [x] 第 2 节 P0 为空；P1 已写明 owner 决策阻塞（tag / D23）；发布台账/发布记录待业主。
- [x] 新踩的坑（历史 tag 不能重建、`check_secrets` 大文件盲区）已写入第 3.2 节。
- [x] 第 4 节命令复制即可运行；不含未定义变量。
- [x] 第 5 节只留一个动作（owner 三项发布凭证 + D23），下一个会话不需要读聊天记录即可执行。
- [x] `audit-round` / `audit-baseline` 已更新为 review-1214 与上一轮回执路径。
