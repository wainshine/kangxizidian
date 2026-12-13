# 康熙楷 KangXi Kai 交接文档（HANDOVER）

> 文档ID：`KX-HO-001`｜状态：生效｜归属：主会话｜生效：`2026-12-13`
> 更新：`2026-12-13 21:44`｜更新者：DSH 编码会话（review-1213 自审）｜session_type：编码/自审
> session-id：`dsh-review-1213-kangxizidian-20261213`｜goal：review-1213 存量项目自服务治理（自审/自修/自验）
> audit-round：`review-1213`｜audit-baseline：`audit/r01/AUDIT-RECEIPT.md`（上一轮回执；本轮开工 HEAD `bad12e1`）
> known_gaps：D23 内容判据待 owner；empty_assign 1,172；缺件 19 字/20 组件；隔离 9 字；100 字签核；09–11/13 卷锚点；DATA 许可细节；tag v2.6.4 非 annotated（待业主）；`registry/releases.yaml` 未登记 v2.6.4（治理侧只读）
> 关联：[README](./README.md)、[project.md](./project.md)、[CHANGELOG](./CHANGELOG.md)、[CONTRACTS](./CONTRACTS.md)、[AGENTS](./AGENTS.md)、[review-1213 回执](./audit/review-1213/AUDIT-RECEIPT.md)、[W1 回执](./audit/r01/AUDIT-RECEIPT.md)

## 1. 状态快照

| 项 | 值 |
|---|---|
| 当前版本 | `2.6.4`（唯一源：[`VERSION`](./VERSION)；SemVer，不带 `v`） |
| Git 分支 / HEAD | `main` / 本文件所在提交（review-1213 交付提交；以 `git log -1` 为准） |
| 未提交改动 | 无（交付回执时 `git status --porcelain` 为空） |
| 版本域 | 产品版本（字体发布） |
| 最近一次验证 | review-1213 自审（`2026-12-13`）：`project_selfcheck` **PASS**（audit/handover/drift/secrets/test-gate 全 0）；冒烟 `bash scripts/check.sh` **SMOKE PASS**；`check_release`（干净树）**1 阻断 + 4 条警告**（阻断=tag 非 annotated；警告=tag 不在 HEAD 属正常 + 3 项发布记录，按已知项披露）；`verify_release` **PASS**（38 files，zip sha `82dc5b…`） |
| 已知失败/报错 | 无运行失败；未闭环项：tag v2.6.2/3/4 为 lightweight（VER-12）、`registry/releases.yaml` 无本仓条目、v2.6.4 发布记录缺 SHA256SUMS/回滚/校验段（均已冻结，按 §2 处置） |
| 后台任务 | 无 |
| 环境状态 | `.venv` 就绪；`work/` 输入约 41 GB 在本机；`康熙字典/` PDF 约 12 GB 不入库；`.git` 约 2.6 MB |

**未提交改动明细**：无。

**最近完成的事**（最多 5 条，按时间倒序）：

1. review-1213 自审闭环并交付回执 [`audit/review-1213/AUDIT-RECEIPT.md`](./audit/review-1213/AUDIT-RECEIPT.md)：五门禁 PASS；`check_release` 的 1 阻断 + 4 条警告逐条分类，可修项已修、需业主/治理侧的已登记（见 §2 与回执 §4）。
2. 补 TST-05 冒烟/锚点入口 [`scripts/check.sh`](./scripts/check.sh)：只读、零网络、实测 <0.1s，检查版本唯一源/A0 入口/HANDOVER 五段/`.gitignore` 关键层/FINALIZE 绑定；已写进 README「测试与验证」。
3. 刷新现行状态文档：`PIPELINE`/`DATA`/`PROJECT-STATE`/`ARCHITECTURE`/`METHOD`/`LAYOUT`/`PLAN-v2.6.3` 统一到 v2.6.4 口径；`scripts/` 顶层清单 28→31（补 `glyph_diff`/`release_inventory`/`verify_release`），同步 `AGENTS.md`/`README.md`/`SCRIPTS.md`。
4. 文档索引补齐：`docs/README.md` 与 `audit/README.md` 登记 `audit/review-1213/`；旧 `audit/r01/` 保留不覆盖。
5. `verify_release` 复核 v2.6.4 冻结包：38 files，zip sha `82dc5b344e796ccd8e46802f339af429129b65bba5ce7cc0e30785c491ccb732`，`VERIFY PASS`。

## 2. 待办

| 优先级 | 事项 | 下一步动作（可直接执行） | 验收标准 | 阻塞/依赖 |
|---|---|---|---|---|
| P0 | 无（v2.6.4 已发布；自审不改业务代码/数据） | 保持 `release/KangXiKai-v2.6.4/` 冻结 | `git status --porcelain` 为空 | 无 |
| P1 | **tag v2.6.2/3/4 均为 lightweight，非 annotated（VER-12；`check_release` 阻断）** | 由 owner 决策：已发布 tag 不擅自移动/删除（VER-14/GIT-06）；下一版发版用 annotated tag；如需回溯重修旧 tag，须 GIT-06 书面同意 | 决策留痕；下一 tag `git cat-file -t v2.6.5` = `tag` | owner 书面决定 |
| P1 | D23 内容判据待 owner | 读 `docs/DECISIONS.md` 的 D23 提案 + `work/lead/content-aspect-analysis-v262.json`，让 owner 在「源墨保真度」与「维持 v2.5.8 差异披露」间书面选择；结果写回 `docs/DECISIONS.md` | D23 状态从“提案”改为“生效/否决”，本表本行结算 | owner 书面决定 |
| P2 | empty_assign 1,172（vol 01–12 668 / vol 00+13 504；含 40 无 lattice） | 先核 `01_0006 L`（发布包 KNOWN-DEBTS 已确认该页是目录/标题页，其“一”不是字头，勿再当缺口）→ CS3-A 对 668 个半版重跑检测/映射 | empty_assign 下降并披露；不补假字 | 00/13 卷口径待 owner |
| P2 | BF-61 mapping 生成器代码已修、未应用（1,764 框变化） | 先 dry-run 对账 + role 审计；**在 D23/role 结论前禁止全量重生成 mapping**（`docs/LAYOUT.md` §2.1） | 非预期改动=0、越界=0 后再应用 | D23/role 审计 |
| P2 | **发布台账/签字记录缺失**：`registry/releases.yaml` 无 kangxizidian 条目；`docs/releases/v2.6.4/` 无 SHA256SUMS/回滚/校验段（`check_release` warning） | 治理仓只读，本会话不能登记；v2.6.4 已冻结，不补写发布记录（发布后只读）；v2.6.5 发版前按 REL-01 三件套准备并 24h 内登记 | owner/治理侧确认 v2.6.4 签字并补登记；下一版三件套齐全 | owner / 治理侧 |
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
| 2026-12-13 | 已发布 tag 不擅自移动/删除；tag 类型与发布台账问题登记待 owner（VER-14/GIT-06） | 破坏性操作必须书面同意；回执只披露不代签 | 本文件 §2 + [`audit/review-1213/AUDIT-RECEIPT.md`](./audit/review-1213/AUDIT-RECEIPT.md) |
| 2026-12-13 | 现行状态文档按 v2.6.4 `FINALIZE.json`/`gate-report-v264` 口径刷新；旧数字保留在带版本标签的历史段落 | 以唯一源与当前冻结包为准，避免旧口径冒充现行 | 本文件 + 各文档头部 |
| 2026-12-01 | 版本唯一源改为根 `VERSION`；根入口四件套 + 契约落地 | W1 派发单 M-P2-3/E-P2-06；DOC-05 唯一入口 | 本文件 + [`CHANGELOG.md`](./CHANGELOG.md) + [`CONTRACTS.md`](./CONTRACTS.md) |

### 3.2 坑（隐性知识，最重要）

| 症状 | 触发条件 | 原因 | 规避/解决 | 状态 |
|---|---|---|---|---|
| `check_release.py --repo kangxizidian` 报路径不存在 | 在治理仓根执行、传项目名 | `--repo` 收的是仓库路径，不是注册表项目名 | 传绝对路径：`--repo /Users/wainshine/newAI/kangxizidian` | 已规避 |
| `check_handover` 报“残留模板占位符” | 文档里用尖括号包裹 repo/ver 之类的占位 | 检查脚本把尖括号当未替换占位符 | 写实际路径/版本；不要用尖括号占位 | 已修（2026-12-13） |
| 冒烟误判 `FINALIZE.sha_final_ok` 失败 | 读包内 `FINALIZE.json` | 包内是 `record_scope=in-package` 凭证，自证字段（`sha_final_ok`/`zip_ok`）只在包外 detached 记录里 | 自证读 `release/KangXiKai-v2.6.4.FINALIZE.json`（包外 detached）；包内只校验版本/字体 sha/包内标记 | 已修（`scripts/check.sh`） |
| `.git` 12 GB，clone/备份极慢 | 仓库长期提交/删除大 PDF | 20 个 unreachable blob（12.23 GiB）只被 reflog 里的 4 个旧提交引用 | 先备份 `.git`，再 `git reflog expire --expire=now --all` + `git gc --prune=now`；证据见 [`audit/r01/AUDIT-RECEIPT.md`](./audit/r01/AUDIT-RECEIPT.md) §3 X-9 | 已修 |
| 只跑 `git gc --prune=now` 体积不降 | reflog 仍指向旧提交 | reflog 也是可达性根 | 先 expire reflog；不要 `git rm --cached` 或重写历史 | 已修 |
| `install_hooks.sh kangxizidian` 相对路径报 `cd: yiAgent/scripts` | 在 `newAI` 根执行 | 脚本先切到目标仓再解析自身相对路径 | 用绝对路径：`bash /Users/wainshine/newAI/yiAgent/scripts/install_hooks.sh /Users/wainshine/newAI/kangxizidian`；已登记治理仓 bug | 规避中 |
| README/文档版本号与 `VERSION` 漂移 | 手写版本展示副本 | 之前无唯一源 | 以 [`VERSION`](./VERSION) 为准；发版同批改展示副本；`scripts/check.sh` 会拦 | 规避中 |
| 新 clone 看不到 `release/`、`work/` | 正常 clone | `.gitignore` 有意排除大文件/产物 | 从发布 zip 或备份取；禁止 `git add -f` | 规避中 |
| 旧文档数字与当前不一致 | 引用历史审计/旧 PROJECT-STATE | 口径已改（E31/E37/E40） | 只用当前 `release/KangXiKai-v2.6.4/FINALIZE.json` + `gate-report-v264`；旧值标时点 | 规避中 |
| 后台任务失败却显示成功 | 命令接 `| tail` | shell 返回最后一段状态 | 用 `scripts/jobrun.sh`（pipefail + EXIT 行）或 `set -o pipefail` | 规避中 |

## 4. 验证命令

```bash
# 1) 冒烟/锚点自检（TST-05；只读、零网络、<60 秒；期望 SMOKE PASS）
bash scripts/check.sh

# 2) 环境自检（约 1 秒）
.venv/bin/python --version

# 3) 项目自服务自检（治理仓只读；约 3 秒）
cd /Users/wainshine/newAI/yiAgent
python3 scripts/project_selfcheck.py --project kangxizidian --json

# 4) 发版就绪（只读；1 阻断=tag 非 annotated；4 条警告=tag 不在 HEAD（正常）+ 3 项发布记录）
python3 scripts/check_release.py --repo /Users/wainshine/newAI/kangxizidian

# 5) v2.6.4 发布包终验（只读；约 1–2 分钟）
cd /Users/wainshine/newAI/kangxizidian
.venv/bin/python scripts/verify_release.py \
  --dir release/KangXiKai-v2.6.4 --zip release/KangXiKai-v2.6.4.zip \
  --finalize-json release/KangXiKai-v2.6.4.FINALIZE.json

# 6) 文档断链（docs/ 有改动时；只读）
python3 /Users/wainshine/newAI/yiAgent/scripts/check_links.py --root /Users/wainshine/newAI/kangxizidian
```

| 验证项 | 命令 | 期望结果 | 上次结果 |
|---|---|---|---|
| 冒烟 | `bash scripts/check.sh` | `SMOKE PASS`，退出 0 | `2026-12-13` 通过（<0.1s） |
| 项目自检 | `project_selfcheck.py --project kangxizidian --json` | `result: PASS`（5 门禁） | `2026-12-13` 通过 |
| 发版就绪 | `check_release.py --repo /Users/wainshine/newAI/kangxizidian` | 已知项：1 阻断（tag 类型）+ 4 条警告（tag 不在 HEAD 属正常 + 3 项冻结记录）；其余 0 | `2026-12-13` 如实记录（未闭环见 §2） |
| 发布包终验 | `verify_release.py --dir ... --zip ...` | 退出 0，SHA/zip/FINALIZE 一致 | `2026-12-13` 通过（`VERIFY PASS`，38 files，zip sha `82dc5b…`） |
| 文档断链 | `check_links.py --root /Users/wainshine/newAI/kangxizidian` | 0 断链 | `2026-12-13` 通过（221 个 Markdown / 99 条链接） |

> 本会话未重跑 `font_build`/`fast_gate`/`release_gate`（自审不改业务代码/数据）；发布包仍为 2026-11-15 finalize 的 v2.6.4。
> 若要复核字形数字，按 `docs/PROJECT-STATE.md` §5 跑 `font_qa`/`fast_gate`，不要复用旧扫描（sidecar 会 fail-closed）。

## 5. 下一步第一个动作

**动作**：读 [`docs/DECISIONS.md`](./docs/DECISIONS.md) 的 D23 提案与 `work/lead/content-aspect-analysis-v262.json`，把「源墨保真度」与「维持 v2.5.8 差异披露」两个选项交 owner 书面选择；选择结果写回 `docs/DECISIONS.md` 后再开 v2.6.5 业务批。同批把 §2 的 P1（tag 类型）与 P2（发布台账/签字）作为 owner 决策清单附上，不擅自改已发布 tag、不代登记治理仓台账。

**为什么是它**：内容闸是里程碑硬条件；D23 未签，v2.6.5 的内容判据/阈值没有合法口径，继续改字形只会重复“口径漂移”。tag/台账是已发布版本的治理凭证，只有 owner 能决定是否回溯处理。

**做完后的预期状态**：`docs/DECISIONS.md` 的 D23 状态从“提案”变为“生效/否决”；本文件 §2 的 D23 行结算；tag/台账项有 owner 书面口径；下一会话才能按 D23 口径跑内容闸。

**如果做不下去**：先跑 §4 的冒烟 + `project_selfcheck` + `git status --porcelain` 收集事实；**不要**在未签前重跑全量 mapping 生成（BUILD-404/BF-61），也不要改 `release/KangXiKai-v2.6.4/`。

---

## 交接自检（结束会话前逐项确认）

- [x] 第 1 节时间、版本、分支、验证结果是本次真实运行结果（见 [`audit/review-1213/AUDIT-RECEIPT.md`](./audit/review-1213/AUDIT-RECEIPT.md)）。
- [x] 第 2 节 P0 为空；P1 已写明 owner 决策阻塞（tag 类型 / D23）。
- [x] 新踩的坑（`check_release --repo` 路径、包内 FINALIZE 无自证字段）已写入第 3.2 节。
- [x] 第 4 节命令复制即可运行；不含未定义变量。
- [x] 第 5 节只留一个动作（D23），并附 owner 决策清单，下一个会话不需要读聊天记录即可执行。
- [x] `audit-round` / `audit-baseline` 已更新为 review-1213 与上一轮回执路径。
