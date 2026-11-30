# 康熙楷 KangXi Kai 交接文档（HANDOVER）

> 文档ID：`KX-HO-001`｜状态：生效｜归属：主会话｜生效：`2026-12-01`
> 更新：`2026-12-01 07:15`｜更新者：DSH 编码会话（W1 整改）｜session_type：编码
> session-id：`dsh-w1-kangxizidian-20261201`｜goal：W1 非代码整改闭环（P1/P2 文档项）｜下一步执行者：主会话/编码会话
> audit-round：`W1/r01`｜audit-baseline：`/Users/wainshine/newAI/yiAgent/reports/w1-dispatch/kangxizidian.md`（治理仓只读）
> known_gaps：D23 内容判据待 owner；empty_assign 1,172；缺件 19 字/20 组件；隔离 9 字；100 字签核；09–11/13 卷锚点；DATA 许可细节
> 关联：[README](./README.md)、[project.md](./project.md)、[CHANGELOG](./CHANGELOG.md)、[CONTRACTS](./CONTRACTS.md)、[AGENTS](./AGENTS.md)、[W1 审计回执](./audit/r01/AUDIT-RECEIPT.md)

## 1. 状态快照

| 项 | 值 |
|---|---|
| 当前版本 | `2.6.4`（唯一源：[`VERSION`](./VERSION)；SemVer，不带 `v`） |
| Git 分支 / HEAD | `main` / 本文件所在提交（W1 交付提交；以 [`audit/r01/AUDIT-RECEIPT.md`](./audit/r01/AUDIT-RECEIPT.md) §5.5 的交付 HEAD 验证为准） |
| 未提交改动 | 无（`git status --porcelain` 为空） |
| 版本域 | 产品版本（字体发布） |
| 最近一次验证 | W1 治理审计 **P0=0 / P1=0 / P2=0 / P3=0**；`check_handover` 不合格 0；`verify_release` **PASS**（38 files）；`2026-12-01` |
| 已知失败/报错 | 无；本会话**未重跑** `font_build`/`fast_gate`/`release_gate`（W1 不改代码/数据） |
| 后台任务 | 无 |
| 环境状态 | `.venv` 就绪；`work/` 输入约 41 GB 在本机；`康熙字典/` PDF 约 12 GB 不入库；`.git` 约 2.6 MB |

**未提交改动明细**：无。

**最近完成的事**（最多 5 条，按时间倒序）：

1. `.git` 从 12.23 GiB 降到 2.6 MB：清理 20 个 unreachable PDF blob（12.23 GiB）及仅存于 reflog 的 4 个旧提交；main 历史 92 个提交与 3 个 tag 不变；备份在 `/tmp/kangxizidian-dotgit-backup-20261201`（验证后可由 owner 删除）。
2. 新增根入口文档 [`HANDOVER.md`](./HANDOVER.md)、[`CHANGELOG.md`](./CHANGELOG.md)、[`CONTRACTS.md`](./CONTRACTS.md)、[`project.md`](./project.md) 与版本唯一源 [`VERSION`](./VERSION)。
3. 复核 W1 派发单 P0/P1/P2 并逐条留证；P1 X-9 与 7 项 P2 文档项闭环，治理仓待办登记在 [`audit/r01/AUDIT-RECEIPT.md`](./audit/r01/AUDIT-RECEIPT.md) §5.4。

## 2. 待办

| 优先级 | 事项 | 下一步动作（可直接执行） | 验收标准 | 阻塞/依赖 |
|---|---|---|---|---|
| P0 | 无（v2.6.4 已发布；W1 非代码整改不阻塞发布） | 保持 `release/KangXiKai-v2.6.4/` 冻结 | `git status --porcelain` 为空 | 无 |
| P1 | D23 内容判据待 owner | 读 `docs/DECISIONS.md` 的 D23 提案 + `work/lead/content-aspect-analysis-v262.json`，让 owner 在「源墨保真度」与「维持 v2.5.8 差异披露」间书面选择；结果写回 `docs/DECISIONS.md` | D23 状态从“提案”改为“生效/否决”，HANDOVER 本行结算 | owner 书面决定 |
| P1 | empty_assign 1,172（vol 01–12 668 / vol 00+13 504；含 40 无 lattice） | 先核 `01_0006 L`（发布包 KNOWN-DEBTS 已确认该页是目录/标题页，其“一”不是字头，勿再当缺口）→ CS3-A 对 668 个半版重跑检测/映射 | empty_assign 下降并披露；不补假字 | 00/13 卷口径待 owner |
| P2 | BF-61 mapping 生成器代码已修、未应用（1,764 框变化） | 先 dry-run 对账 + role 审计；**在 D23/role 结论前禁止全量重生成 mapping**（`docs/LAYOUT.md` §2.1） | 非预期改动=0、越界=0 后再应用 | D23/role 审计 |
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
| 2026-12-01 | 版本唯一源改为根 `VERSION`；根入口四件套 + 契约落地 | W1 派发单 M-P2-3/E-P2-06；DOC-05 唯一入口 | 本文件 + [`CHANGELOG.md`](./CHANGELOG.md) + [`CONTRACTS.md`](./CONTRACTS.md) |

### 3.2 坑（隐性知识，最重要）

| 症状 | 触发条件 | 原因 | 规避/解决 | 状态 |
|---|---|---|---|---|
| `.git` 12 GB，clone/备份极慢 | 仓库长期提交/删除大 PDF | 20 个 unreachable blob（12.23 GiB）只被 reflog 里的 4 个旧提交引用 | 先备份 `.git`，再 `git reflog expire --expire=now --all` + `git gc --prune=now`；证据见 [`audit/r01/AUDIT-RECEIPT.md`](./audit/r01/AUDIT-RECEIPT.md) §3 X-9 | 已修 |
| 只跑 `git gc --prune=now` 体积不降 | reflog 仍指向旧提交 | reflog 也是可达性根 | 先 expire reflog；不要 `git rm --cached` 或重写历史 | 已修 |
| `install_hooks.sh kangxizidian` 相对路径报 `cd: yiAgent/scripts` | 在 `newAI` 根执行 | 脚本先切到目标仓再解析自身相对路径 | 用绝对路径：`bash /Users/wainshine/newAI/yiAgent/scripts/install_hooks.sh /Users/wainshine/newAI/kangxizidian`；已登记治理仓 bug | 规避中 |
| README/文档版本号与 `VERSION` 漂移 | 手写版本展示副本 | 之前无唯一源 | 以 [`VERSION`](./VERSION) 为准；发版同批改展示副本；治理 `registry.version_source` 待改 | 规避中 |
| 新 clone 看不到 `release/`、`work/` | 正常 clone | `.gitignore` 有意排除大文件/产物 | 从发布 zip 或备份取；禁止 `git add -f` | 规避中 |
| 旧文档数字与当前不一致 | 引用历史审计/旧 PROJECT-STATE | 口径已改（E31/E37/E40） | 只用当前 `release/KangXiKai-v2.6.4/FINALIZE.json` + `gate-report`；旧值标时点 | 规避中 |
| 后台任务失败却显示成功 | 命令接 `| tail` | shell 返回最后一段状态 | 用 `scripts/jobrun.sh`（pipefail + EXIT 行）或 `set -o pipefail` | 规避中 |

## 4. 验证命令

```bash
# 1) 环境自检（约 1 秒）
.venv/bin/python --version

# 2) W1 文档/治理审计（约 10 秒；输出写 /tmp，避免修改治理仓）
cd /Users/wainshine/newAI
python3 yiAgent/scripts/audit_projects.py --projects kangxizidian --no-write --fail-on none \
  --json-out /tmp/kangxi-audit.json --md-out /tmp/kangxi-audit.md
python3 yiAgent/scripts/check_handover.py --projects kangxizidian

# 3) 仓库体积（应 <1 GB；当前约 2.6 MB）
cd /Users/wainshine/newAI/kangxizidian
test "$(du -sm .git | awk '{print $1}')" -lt 1024 && echo GIT_SIZE_OK

# 4) v2.6.4 发布包终验（只读；约 1–2 分钟，需 release/ 与 work/）
.venv/bin/python scripts/verify_release.py \
  --dir release/KangXiKai-v2.6.4 --zip release/KangXiKai-v2.6.4.zip \
  --finalize-json release/KangXiKai-v2.6.4.FINALIZE.json
```

| 验证项 | 命令 | 期望结果 | 上次结果 |
|---|---|---|---|
| 治理审计 | `audit_projects.py --projects kangxizidian` | `P0=0 P1=0 P2=0 P3=0`，退出 0 | `2026-12-01` 通过（issue 0，A0） |
| 交接文档 | `check_handover.py --projects kangxizidian` | 不合格 0，退出 0 | `2026-12-01` 通过（0 不合格） |
| 仓库体积 | `du -sh .git` | 小于 1 GB | `2026-12-01` 通过（2.6 MB） |
| 发布包终验 | `verify_release.py --dir ... --zip ... --finalize-json ...` | 退出 0，SHA/zip/FINALIZE 一致 | `2026-12-01` 通过（`VERIFY PASS`，38 files，zip sha `82dc5b…`） |

> 本会话只做 W1 文档/仓库整改，**没有**重新构建字体或重跑全闸；发布包仍为 2026-11-15 finalize 的 v2.6.4。
> 若要复核字形数字，按 `docs/PROJECT-STATE.md` §5 跑 `font_qa`/`fast_gate`，不要复用旧扫描（sidecar 会 fail-closed）。

## 5. 下一步第一个动作

**动作**：读 [`docs/DECISIONS.md`](./docs/DECISIONS.md) 的 D23 提案与 `work/lead/content-aspect-analysis-v262.json`，把「源墨保真度」与「维持 v2.5.8 差异披露」两个选项交 owner 书面选择；选择结果写回 `docs/DECISIONS.md` 后再开 v2.6.5 业务批。

**为什么是它**：内容闸是里程碑硬条件；D23 未签，v2.6.5 的内容判据/阈值没有合法口径，继续改字形只会重复“口径漂移”。

**做完后的预期状态**：`docs/DECISIONS.md` 的 D23 状态从“提案”变为“生效/否决”；本文件 §2 的 P1 行结算；下一会话才能按 D23 口径跑内容闸。

**如果做不下去**：先跑 §4 的治理审计 + `git status --porcelain` 收集事实；**不要**在未签前重跑全量 mapping 生成（BUILD-404/BF-61），也不要改 `release/KangXiKai-v2.6.4/`。

---

## 交接自检（结束会话前逐项确认）

- [x] 第 1 节时间、版本、分支、验证结果是本次真实运行结果（见 [`audit/r01/AUDIT-RECEIPT.md`](./audit/r01/AUDIT-RECEIPT.md)）。
- [x] 第 2 节 P0 为空；P1 已写明 owner 决策阻塞。
- [x] 新踩的坑（`.git` 清理、hook 绝对路径、版本源）已写入第 3.2 节。
- [x] 第 4 节命令复制即可运行；不含未定义变量。
- [x] 第 5 节只留一个动作，下一个会话不需要读聊天记录即可执行。
- [x] `audit-round` / `audit-baseline` 已更新为 W1/r01 与派发单路径。
