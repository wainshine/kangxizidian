# 康熙楷 KangXi Kai 审计回执 — 2026-12-18

> 回执ID：`RCPT-KX-20261218-01`｜对应报告ID：`none`（业务仓自服务自审；本轮无治理仓审计报告，结论为自审，不替代 L2）
> 审计轮次：`review-1218`｜整改执行：DSH 编码会话（lead；自审/自修/自验；子智能体 `doc-drift-review` 只读复核）｜回执提交：`2026-12-18`｜复验状态：待复验
> 整改基线：`audit/review-1214/AUDIT-RECEIPT.md`（上一轮回执；本轮开工 HEAD `eea19e7`）｜当前 HEAD：本回执与 HANDOVER 收口所在提交（自指；以 `git log -1` 为准）
> 整改提交：`7ffbf2d`（轮次/文档漂移批次）+ `a4b5544`（索引文件名补正）｜回执初提：本文件所在提交
> 自检：`cd /Users/wainshine/newAI/kangxizidian && GOV_PATH=/Users/wainshine/newAI/yiAgent python3 "$GOV_PATH/scripts/project_selfcheck.py" --project kangxizidian --repo "$PWD" --run-tests --history --json` → `result: PASS`（摘要见 §6）
> 范围：yiAgent 规范带入的 review-1218 自审；刷新当前轮次指针与索引，类级修正现行文档的计数/版本/索引漂移；不改业务代码、字体、数据、`release/`、tag、治理仓与历史回执。

## 0. 范围与方法

- **注册/监控**：`registry/projects.yaml` 有 `kangxizidian`（T1、A0），按监控仓用 `project_selfcheck.py`；`machine_profile.py` 输出 machine=newAI、root=/Users/wainshine/newAI、repo=/Users/wainshine/newAI/yiAgent；只读 newAI 治理仓，未使用 Workman 路径。
- **必读**：本仓 `AGENTS.md`、`HANDOVER.md`、`project.md`、`CONTRACTS.md`；治理仓 `AGENTS.md`、`docs/QUICKSTART.md`、`docs/05-审计规范.md`、`docs/14-项目注册与接入.md` §14.3.1、`templates/AUDIT-RECEIPT.template.md`；按需查 `docs/04-Git与隐私.md` GIT-08/GIT-12/GIT-14。
- **开工基线**（2026-12-18 19:27:54 CST）：

```text
本仓 git rev-parse HEAD → eea19e7938a201137f76ef97aaf36c170f3ad0b8
本仓 git branch --show-current → main
本仓 git status --short → （空）
治理仓 git rev-parse HEAD → db200e5a3f1a4b0c738a2a85bb9a83bc39889111
治理仓 git branch --show-current → main
治理仓 git status --short → （空）
```

- **基线清单**：空（开工 `git status --short` 无任何条目）；最终 `git status --short` 为空，未超出基线。
- **对象**：开工 HEAD `eea19e7`（clean，dirty=false）；整改提交 `7ffbf2d`、`a4b5544`；本回执与收口 HANDOVER 所在提交为最终 HEAD（自指）。上一轮 `audit/review-1214/`、`audit/review-1213/`、`audit/r01/` 均不改写。
- **边界**：治理仓只读（未改/未提交/未 push/未 tag/未改 registry）；本仓只本地 `add`/`commit`（作者 `yiAgent <yiAgent@local>` + `AI-Harness`/`AI-Model` trailer）；未 `pull`/`push`/`reset`/`checkout`/改历史；未动 tag、`release/`、`work/` 数据、字体、业务代码；按 D-031 证据内嵌本回执，未新建 `evidence/` 目录；未用 `--exclude` 掩盖。
- **方法**：`project_selfcheck.py --history --run-tests --json` + `check.sh` + `check_links`/`check_secrets`/`check_handover`/`check_drift`/`check_boundary`/`check_release`/`verify_release`/`audit_projects` + 文件计数与权威产物对账；另由只读子智能体对现行文档做一次独立一致性复核（未写文件，其发现均经主会话复算后才采纳）。
- **覆盖维度**：D1 文档/交接；D2 规格/需求（A0 无强制 requirements，project/CONTRACTS 核对）；D3 代码质量（31 个顶层脚本编译 0 错；未改代码）；D4 测试门禁；D5 数据/产物（`verify_release`、`FINALIZE`/`gate-report`/`build_stats` 对账）；D6 契约/跨仓边界；D7 隐私/安全；D8 版本/变更；D9 资源/并发（未跑重负载）；D10 可维护性/索引。
- **常规门禁/产物复核（未发现新问题）**：

```text
bash scripts/check.sh → SMOKE PASS: version=2.6.4；A0 入口齐；HANDOVER 五段；.gitignore 关键层；FINALIZE 绑定（如有）；退出 0
verify_release.py --dir release/KangXiKai-v2.6.4 --zip release/KangXiKai-v2.6.4.zip --finalize-json release/KangXiKai-v2.6.4.FINALIZE.json
→ VERIFY PASS；files=38；zip_sha256=82dc5b344e796ccd8e46802f339af429129b65bba5ce7cc0e30785c491ccb732；退出 0
check_boundary.py --all --baseline registry/boundary-baseline.json → 基线 70 项｜新增 0｜已修复 0；退出 0（本仓 2 条历史 COD-11 在基线）
find audit -type d -name evidence → 无输出；audit/_history 51 文件、audit/release-evidence 10 文件（保留不删）
check_release.py --repo /Users/wainshine/newAI/kangxizidian → 退出 1：阻断 1（tag v2.6.4 非 annotated，VER-12）+ 4 条警告（tag 不在 HEAD；发布说明缺“回滚”“校验”段；无 SHA256SUMS），均为继承待业主项（见 §4）
```

## 1. 整改总览

| 项 | 数量 | 说明 |
|---|---|---|
| 报告问题总数 | 10 | 本轮自审自建编号 `SELF-KX-1218-01…10`（无治理报告；P0=0、P1=0、P2=9、P3=1） |
| 已闭环 | 10 | 逐条见第 2 节；整改提交 `7ffbf2d`（`07` 另有 `a4b5544`） |
| 部分完成 | 0 | — |
| 未整改 | 0 | — |
| 申请豁免 | 0 | — |

一句话结论：**review-1218 自审新增 P0/P1=0；10 项自审问题（P2=9、P3=1）全部闭环；`project_selfcheck --run-tests --history` PASS、`check.sh` SMOKE PASS、`verify_release` PASS、`check_links` 0 断链**；继承 review-1213/review-1214 的未闭环发布凭证与 D23 待 owner 项继续如实披露在 §4，未掩盖。本结论为项目自审，不替代 L2 独立审计。

## 2. 问题闭环明细

| 问题ID | 等级 | 整改动作（改了什么） | 修改文件 | commit | 复现/验证命令 | 实际结果 | 自检结论 |
|---|---|---|---|---|---|---|---|
| SELF-KX-1218-01 | P2 | 轮次指针仍在 review-1214、Git 授权名单未含 review-1218：刷新 AGENTS/HANDOVER/README/docs README/audit README/CHANGELOG 的当前轮次声明；AGENTS §1/§7 授权名单加 review-1218；补 review-1218 条目与回执索引 | `AGENTS.md`; `HANDOVER.md`; `README.md`; `docs/README.md`; `audit/README.md`; `CHANGELOG.md` | `7ffbf2d` | `grep -rn "review-1218" AGENTS.md README.md HANDOVER.md docs/README.md audit/README.md CHANGELOG.md`；`grep -n "review-1218" AGENTS.md` | 8 个文件命中；AGENTS 第 23/41/114 行、README 第 134–138 行、docs/README 第 24 行、audit/README 第 15 行、CHANGELOG 第 14 行 | 已闭环 |
| SELF-KX-1218-02 | P2 | 脚本盘点计数/清单停留在旧版：ARCHITECTURE 顶层 28→31、oneoff 26→33 并补 3 个顶层脚本；SCRIPTS §0.1.2 26→33 并补 7 个脚本分组；oneoff README 同步 31/33 与分组 | `docs/ARCHITECTURE.md`; `docs/reference/SCRIPTS.md`; `scripts/oneoff/README.md` | `7ffbf2d` | `find scripts -maxdepth 1 -name '*.py' \| wc -l`；`find scripts/oneoff -maxdepth 1 -name '*.py' \| wc -l`；Python 比对清单 | 31；33；oneoff 33 个全部出现在 SCRIPTS 与 oneoff README；ARCHITECTURE 已列出 `release_inventory`/`verify_release`/`glyph_diff` | 已闭环 |
| SELF-KX-1218-03 | P2 | `release-evidence/` 实为 5 个版本 10 个文件（gate-report 全 pass=true），三处仍写 4 版：audit README、PROJECT-STATE、WORK-MAP 统一改为 5 版 | `audit/README.md`; `docs/PROJECT-STATE.md`; `docs/reference/WORK-MAP.md` | `7ffbf2d` | `find audit/release-evidence -type f \| wc -l`；`python3 -c "import glob,json; print([(json.load(open(f))['version'],json.load(open(f))['pass']) for f in sorted(glob.glob('audit/release-evidence/*gate-report*.json'))])"`；三处 grep “5 版” | 10；`[('2.5.6', True), ('2.5.7', True), ('2.5.8', True), ('2.6.0', True), ('2.6.1', True)]`；audit README:11、PROJECT-STATE:49、WORK-MAP:39 均 5 | 已闭环 |
| SELF-KX-1218-04 | P2 | “当前”标记仍指 v2.6.1/v350 与旧标题：WORK-MAP 改 v2.6.1（历史）+ 新增 v2.6.4（当前）行并改 cache_ver 规则；VERSION-HISTORY 标题到 v2.6.4、v2.6.1“当前基线”改历史、v2.6.2 行标候选阶段；WORK-CLEANUP 增加历史时效注记 | `docs/reference/WORK-MAP.md`; `docs/VERSION-HISTORY.md`; `docs/reference/WORK-CLEANUP.md` | `7ffbf2d` | `grep -n "v2.6.4（当前）\|当前保留 v2.6.4" docs/reference/WORK-MAP.md`；`head -1 docs/VERSION-HISTORY.md`；`python3 -c "import json; d=json.load(open('work/font/build/KangXiKai-v2.6.4.build_stats.json')); print(d['cache_ver'], d['cache']['files'])"` | WORK-MAP:38/52 当前 v2.6.4 与 cache_ver；VERSION-HISTORY 标题 `v0.3 → v2.6.4`、第 69 行历史、第 70 行候选阶段；`cache_ver=6b61b824_0bf0dfce1496_d70038dd4d52`、17,014 文件 | 已闭环 |
| SELF-KX-1218-05 | P2 | PROJECT-STATE 旧状态/自相矛盾：v2.6.2 错标“上一版”→ 补 v2.6.3 上一版并把 v2.6.2 标历史；补 v2.6.4 复核快照（round-007，owner-freeze）；round-004 标 v2.6.2 期历史；v2.5.8 标“累计披露参照”（现行内容闸基线 v2.6.3）；§4 下一步改到 v2.6.5 候选池与待 owner 项；头部日期更新 | `docs/PROJECT-STATE.md` | `7ffbf2d` | `grep -nE "v2.6.3 正式包（上一版）\|v2.6.2 正式包（历史）\|round-007-v264\|累计披露参照\|v2.6.5 候选池" docs/PROJECT-STATE.md` | 第 32、33、46、48、69 行命中；round-007 `owner-freeze.json` status=frozen（2026-11-15） | 已闭环 |
| SELF-KX-1218-06 | P2 | PLAN-v2.6.3 把已撤回首包 SHA `6dd473b9…` 当发布基线、缺口写 6,300：改为 r1 SHA `2414847b…` 并注首包撤回（E41）；缺口 6,300→6,299 | `docs/plans/PLAN-v2.6.3.md` | `7ffbf2d` | `python3 -c "import json; print(json.load(open('release/KangXiKai-v2.6.3/FINALIZE.json'))['font_sha256'])"`；`shasum -a 256 release/KangXiKai-v2.6.3/KangXiKai-Regular-v2.6.3.ttf`；`grep -n "6,299" docs/plans/PLAN-v2.6.3.md` | FINALIZE 与 TTF 均 `2414847b88457ffaee11fa2a2e89e3c456aa14efd867904119f032485b5a360f`；PLAN 第 16 行 r1 SHA、第 23/48 行 6,299 | 已闭环 |
| SELF-KX-1218-07 | P2 | EXPERIMENTS 索引停在 E1–E37、漏 E28/E38–E44 与 10 个 changeset、3 个文件名缩略/日期错：范围改 E1–E44，补 E28/E38–E44 行与缺失 changeset 行并改全名；docs/README 范围同步 | `docs/reference/EXPERIMENTS.md`; `docs/README.md` | `7ffbf2d`; `a4b5544` | `grep -c '^## E' docs/ERRATA.md`；`ls work/changesets/cs-*.json \| wc -l`；`python3` 比对 22 个文件名是否全在索引 | ERRATA 44 条；changeset 22 个；索引缺失=[]；E28:20、E38:30、E44:36 行；docs/README:56 已改 E1–E44 | 已闭环 |
| SELF-KX-1218-08 | P2 | CHANGELOG v2.6.2 验证指向不存在的 `release/KangXiKai-v2.6.2/FINALIZE.json`：改为确实存在的 `gate-report-v262.json` 并列 `release/RELEASE-INVENTORY.tsv` | `CHANGELOG.md` | `7ffbf2d` | `test -e release/KangXiKai-v2.6.2/FINALIZE.json; echo $?`；`test -e release/KangXiKai-v2.6.2/gate-report-v262.json; echo $?`；`python3 -c "import json;d=json.load(open('release/KangXiKai-v2.6.2/gate-report-v262.json'));print(d['version'],d['pass'])"` | 旧指针 exit 1；新指针 exit 0；`2.6.2 True`；CHANGELOG:32 已改 | 已闭环 |
| SELF-KX-1218-09 | P2 | WORKFLOW §11“立即执行的动作”仍是 v2.6.2 前旧撤包指令（若照做会撤回已发布正式包）：标题标历史失效并加注记指向 §10 版本策略与 RELEASE-INVENTORY，保留原文 | `docs/WORKFLOW.md` | `7ffbf2d` | `grep -n "## 11\|历史注记（2026-12-18 review-1218）" docs/WORKFLOW.md` | 第 233 行标题已标“2026-11-12 历史动作，已失效，不再执行”；第 235 行注记明确 v2.6.2/v2.6.3/v2.6.4 不要撤回 | 已闭环 |
| SELF-KX-1218-10 | P3 | docs README 第 4 行写“必读 5 个”，同文件 §A 标题与实列为 6 个：改为“必读 6 个” | `docs/README.md` | `7ffbf2d` | `grep -n "必读 6 个\|必读入口（6）" docs/README.md` | 第 4 行与第 28 行一致 | 已闭环 |

**填写规则说明**：`修改文件`只列实际改动的文件；`commit` 为包含该修改的提交短哈希（`07` 的索引文件名补正在 `a4b5544`）；回执文件自身与 HANDOVER 收口在最终提交（自指）；`复现/验证命令`在仓库根或治理仓根可独立运行。

## 3. 逐条证据

> 复跑环境：`/Users/wainshine/newAI/kangxizidian`（main；整改提交 `7ffbf2d`/`a4b5544`）；治理仓 `/Users/wainshine/newAI/yiAgent` 只读；时间 2026-12-18 19:28–19:40（Asia/Shanghai）。

### SELF-KX-1218-01（轮次指针仍在 review-1214、Git 授权名单未含 review-1218）

- **原问题与证据**（自审，`git show eea19e7:<file>`）：

```text
命令：git show eea19e7:AGENTS.md | grep -n "review-1214" | head -3
输出：23:... 存量治理轮次（review-1213 / review-1214）在业主授权下可在本地 main commit ...
      40:... review-1214 自审（2026-12-14）：自服务治理轮次 ...
      113:... 本地 main commit 仅限业主授权的存量治理轮次（review-1213 / review-1214，D-033） ...
命令：git show eea19e7:README.md | grep -n "当前轮次"
输出：134:**当前轮次（review-1214，2026-12-14）**：自服务治理自审 ...
命令：git show eea19e7:docs/README.md | grep -n "本轮"
输出：24:| 审计 | + [review-1214 自审回执（本轮）] ...
依据：docs/14 §14.3.1 步骤 6 要求每轮写入 docs/README、HANDOVER、AGENTS、README；本轮为 review-1218；AGENTS 需列本轮本地 main 授权。
```

- **整改后证据**：

```text
命令：grep -n "review-1218" AGENTS.md README.md docs/README.md audit/README.md CHANGELOG.md
输出：AGENTS.md:23: ...（review-1213 / review-1214 / review-1218）...
      AGENTS.md:41:- **review-1218 自审（2026-12-18）**：...
      AGENTS.md:114:- 本地 main commit 仅限 ...（review-1213 / review-1214 / review-1218，D-033）...
      README.md:134:**当前轮次（review-1218，2026-12-18）**：...
      README.md:138:... 自审回执见 [audit/review-1218/AUDIT-RECEIPT.md](...) ...
      docs/README.md:24:| 审计 | + [review-1218 自审回执（本轮）] ...
      audit/README.md:15:| `review-1218/` | review-1218 自服务自审回执（2026-12-18；`RCPT-KX-20261218-01`；自审，不替代 L2） |
      CHANGELOG.md:14:- review-1218 自审治理（2026-12-18）：...
时间：2026-12-18 19:36
```

- **回归测试**：`bash scripts/check.sh` → `SMOKE PASS`（退出 0）；`check_handover` 不合格 0；`project_selfcheck --run-tests --history` → PASS。
- **关联变更**：CHANGELOG `[未发布]` 第 14 行；CONTRACTS 未变（无契约变更）。

### SELF-KX-1218-02（脚本计数/清单漂移：28/26 vs 实测 31/33）

- **原问题与证据**（自审，`git show eea19e7:<file>`）：

```text
命令：git show eea19e7:docs/ARCHITECTURE.md | grep -nE "28 个|26 个|\| 28 \||\| 26 \|"
输出：92:├── *.py                  # 28 个 = 现行管线（...
      93:├── oneoff/               # 26 个 + README = 一次性脚本（4 组，...
      101:| 顶层 `*.py` | 28 | 现行管线：...
      102:| `oneoff/` | 26 | A 当前真源生成 ...
命令：git show eea19e7:docs/reference/SCRIPTS.md | grep -n "一次性脚本 26\|一次性脚本（.*26"
输出：16:├── oneoff/                  # 一次性脚本 26 个 + README ...
      37:### 0.1.2 一次性脚本（`scripts/oneoff/`，26）
命令：find scripts -maxdepth 1 -name '*.py' | wc -l；find scripts/oneoff -maxdepth 1 -name '*.py' | wc -l
输出：31；33（实际为 31/33，oneoff 漏 7 个）
```

- **整改后证据**：

```text
命令：find scripts -maxdepth 1 -name '*.py' | wc -l；find scripts/oneoff -maxdepth 1 -name '*.py' | wc -l
输出：31；33
命令：python3 比对清单（见 §2 命令）
输出：oneoff actual= 33 missing_in_doc= []；oneoff README missing= []；changesets actual= 22 missing= []
命令：grep -nE "31 个|33 个" docs/ARCHITECTURE.md docs/reference/SCRIPTS.md scripts/oneoff/README.md
输出：ARCHITECTURE 92/93/101/102 为 31/33；SCRIPTS 15/16 为 31/33；oneoff README 4 为 31、16 为 33
时间：2026-12-18 19:36
```

- **回归测试**：`check_links` 0 断链（回执落盘后）；`bash scripts/check.sh` → SMOKE PASS；31 个顶层脚本 `py_compile` 通过。
- **关联变更**：CHANGELOG 第 14 行；无业务代码/脚本改动（仅 README）。

### SELF-KX-1218-03（release-evidence 4 版 vs 实际 5 版）

- **原问题与证据**（自审，`git show eea19e7:<file>`）：

```text
命令：git show eea19e7:audit/README.md | grep -n "4 个曾"
输出：11:| `release-evidence/` | 4 个曾通过闸历史版本的 gate-report 与 SHA256SUMS |
命令：git show eea19e7:docs/PROJECT-STATE.md | grep -n "4 版"；git show eea19e7:docs/reference/WORK-MAP.md | grep -n "4 版"
输出：PROJECT-STATE:47: ... 52 版元数据 + 4 版闸证据 |
      WORK-MAP:38: ... audit/release-evidence/（4 版闸报告+SHA） |
命令：find audit/release-evidence -type f | wc -l
输出：10（5 版本 × gate-report + SHA256SUMS）
```

- **整改后证据**：

```text
命令：find audit/release-evidence -type f | wc -l
输出：10
命令：python3 -c "import glob,json; print([(json.load(open(f))['version'],json.load(open(f))['pass']) for f in sorted(glob.glob('audit/release-evidence/*gate-report*.json'))])"
输出：[('2.5.6', True), ('2.5.7', True), ('2.5.8', True), ('2.6.0', True), ('2.6.1', True)]
命令：grep -n "5 个曾通过\|5 版" audit/README.md docs/PROJECT-STATE.md docs/reference/WORK-MAP.md
输出：audit/README.md:11（5 个 ... 共 10 个文件）；docs/PROJECT-STATE.md:49（5 版闸证据）；docs/reference/WORK-MAP.md:39（5 版闸报告+SHA）
时间：2026-12-18 19:36
```

- **回归测试**：`bash scripts/check.sh` → SMOKE PASS；`check_links` 0 断链；`project_selfcheck --run-tests --history` → PASS。
- **关联变更**：CHANGELOG 第 14 行。

### SELF-KX-1218-04（WORK-MAP/VERSION-HISTORY/WORK-CLEANUP 的“当前”停留在 v2.6.1 与 v350）

- **原问题与证据**（自审，`git show eea19e7:<file>`）：

```text
命令：git show eea19e7:docs/reference/WORK-MAP.md | grep -n "当前"
输出：37:| v2.6.1（当前） | **重构后首版（全量）** | ... cache v350 ...
      51:   - ... 仅保留 **v350**（当前）+ 需要回归的 tag ...
命令：git show eea19e7:docs/VERSION-HISTORY.md | sed -n '1p;69p'
输出：# 版本历史（v0.3 → v2.6.2）...
      | v2.6.1 | ... | **保留（当前基线）** |
命令：python3 -c "import json; d=json.load(open('work/font/build/KangXiKai-v2.6.4.build_stats.json')); print(d['cache_ver'], d['cache']['dir'], d['cache']['files'])"
输出：6b61b824_0bf0dfce1496_d70038dd4d52 work/font/build/cache/6b61b824_0bf0dfce1496_d70038dd4d52 17014
```

- **整改后证据**：

```text
命令：grep -n "v2.6.4（当前）\|当前保留 v2.6.4" docs/reference/WORK-MAP.md
输出：38:| **v2.6.4（当前）** | 修补（字形正确性 + 证据硬化） | ...
      52:   - ... 当前保留 v2.6.4 使用的 `6b61b824_0bf0dfce1496_d70038dd4d52` ... 17,014 文件 ... 平铺 v350_* 仅作留档、不是当前缓存 ...
命令：head -1 docs/VERSION-HISTORY.md；grep -n "保留（历史）\|候选阶段" docs/VERSION-HISTORY.md
输出：# 版本历史（v0.3 → v2.6.4）——...
      69:... | **保留（历史）** |
      70:... | 候选阶段（历史；... 正式见下行） |
命令：grep -n "时效注记（2026-12-18 review-1218）" docs/reference/WORK-CLEANUP.md
输出：3:> **时效注记（2026-12-18 review-1218）**：本文是 2026-11-12 清理执行记录；... 不是当前 v2.6.4 的构建命令 ...
时间：2026-12-18 19:36
```

- **回归测试**：`check_links` 0 断链；`check.sh` SMOKE PASS；`check_drift` 0 项。
- **关联变更**：CHANGELOG 第 14 行。

### SELF-KX-1218-05（PROJECT-STATE 旧状态/自相矛盾）

- **原问题与证据**（自审，`git show eea19e7:docs/PROJECT-STATE.md`）：

```text
命令：git show eea19e7:docs/PROJECT-STATE.md | grep -nE "上一版）|待 owner 复看|内容闸基线|CS3-A|CS3-B"
输出：32:| v2.6.2 正式包（上一版） | ...
      44:| **修复验证包（第 2 轮）** | ... | E37 修复后待 owner 复看 |
      46:| 重构前基线 | release/KangXiKai-v2.5.8/（8 项闸 PASS） | 内容闸基线 |
      67:1. **CS3-A（进行中）**：...
      68:2. **CS3-B（v2.6.3）**：...
依据：同文件第 10 行已写“上一版 v2.6.3”；v2.6.4 已发布；现行内容闸基线为 v2.6.3（PIPELINE §7）。
```

- **整改后证据**：

```text
命令：grep -nE "v2.6.3 正式包（上一版）|v2.6.2 正式包（历史）|round-007-v264|累计披露参照|v2.6.5 候选池" docs/PROJECT-STATE.md
输出：32:| v2.6.3 正式包（上一版） | release/KangXiKai-v2.6.3/ ...（font 2414847b… ...）
      33:| v2.6.2 正式包（历史） | ...
      46:| **v2.6.4 复核快照（当前）** | work/review/round-007-v264/ ... | owner 已冻结（2026-11-15，owner-freeze.json）...
      48:| 重构前基线 | release/KangXiKai-v2.5.8/ ... | 累计披露参照（v2.6.4 内容闸基线为 v2.6.3） |
      69:1. **v2.6.5 候选池**：...
命令：head -c 200 work/review/round-007-v264/owner-freeze.json
输出：{"round": "round-007-v264", "status": "frozen", "by": "owner", "ts": "2026-11-15T10:38:51+08:00", ...}
时间：2026-12-18 19:36
```

- **回归测试**：`check.sh` SMOKE PASS；`check_handover` 不合格 0；`check_drift` 0 项。
- **关联变更**：CHANGELOG 第 14 行；PROJECT-STATE 头部日期 `2026-12-18`。

### SELF-KX-1218-06（PLAN-v2.6.3 用已撤回首包 SHA 当基线、缺口 6,300）

- **原问题与证据**（自审，`git show eea19e7:docs/plans/PLAN-v2.6.3.md`）：

```text
命令：git show eea19e7:docs/plans/PLAN-v2.6.3.md | grep -nE "6dd473b9|6,300"
输出：16:  `6dd473b96e356989959825720354ae8aca6749e6f7e3f7b6aeee1722e959104e`（17,006 字），
      48:- 缺口 6,300 策略（BF-41）：...
命令：python3 -c "import json; print(json.load(open('release/KangXiKai-v2.6.3/FINALIZE.json'))['font_sha256'])"
输出：2414847b88457ffaee11fa2a2e89e3c456aa14efd867904119f032485b5a360f
（6dd473b9… 是 E41 已撤回首包；同文第 23 行已写缺口 6,299）
```

- **整改后证据**：

```text
命令：grep -nE "2414847b|6,299" docs/plans/PLAN-v2.6.3.md
输出：16:  `2414847b88457ffaee11fa2a2e89e3c456aa14efd867904119f032485b5a360f`（17,006 字；r1，首包 `6dd473b9…` 已撤回，E41），
      23:- 覆盖：... 缺口 6,299；
      48:- 缺口 6,299 策略（BF-41）：...
命令：shasum -a 256 release/KangXiKai-v2.6.3/KangXiKai-Regular-v2.6.3.ttf
输出：2414847b88457ffaee11fa2a2e89e3c456aa14efd867904119f032485b5a360f  release/KangXiKai-v2.6.3/KangXiKai-Regular-v2.6.3.ttf
时间：2026-12-18 19:36
```

- **回归测试**：`verify_release` 仍 PASS（38 files，zip sha `82dc5b…`）；`check.sh` SMOKE PASS；`check_drift` 0 项。
- **关联变更**：CHANGELOG 第 14 行。

### SELF-KX-1218-07（EXPERIMENTS 索引停在 E1–E37、漏 E28/E38–E44 与 changeset）

- **原问题与证据**（自审，`git show eea19e7:<file>`）：

```text
命令：git show eea19e7:docs/reference/EXPERIMENTS.md | grep -nE "E1–E37|E37 \|"
输出：4:> docs/ERRATA.md（E1–E37，...）
      28:| E37 | owner 复核 77 格修复 ...
命令：git show eea19e7:docs/README.md | grep -n "E1–E37"
输出：56:| `reference/EXPERIMENTS.md` | 实验与探索索引（E1–E37、changesets、失败实验） |
命令：grep -c '^## E' docs/ERRATA.md；ls work/changesets/cs-*.json | wc -l
输出：44；22（索引只列到 E37 与部分 changeset）
```

- **整改后证据**：

```text
命令：grep -nE "E1–E44|E28 \||E38 \||E44 \|" docs/reference/EXPERIMENTS.md docs/README.md
输出：EXPERIMENTS:4 E1–E44；20 E28；30 E38；36 E44；docs/README:56 E1–E44
命令：python3（比对 work/changesets/cs-*.json 文件名与 EXPERIMENTS）
输出：changesets actual= 22 missing= []
命令：grep -n "cs-20261114-v263-r1\|cs-20261114-v264" docs/reference/EXPERIMENTS.md
输出：60:| `cs-20261114-v263-r1` | v2.6.3 r1 返工 ...
      61:| `cs-20261114-v264` | v2.6.4「字」mapping 修正 ...
时间：2026-12-18 19:36（补正 `a4b5544`：3 个缩略/日期不符文件名改为全名）
```

- **回归测试**：`check_links` 0 断链；`check_drift` 0 项。
- **关联变更**：CHANGELOG 第 14 行；docs/README 第 56 行。

### SELF-KX-1218-08（CHANGELOG 指向不存在的 v2.6.2 FINALIZE）

- **原问题与证据**（自审，`git show eea19e7:CHANGELOG.md`）：

```text
命令：git show eea19e7:CHANGELOG.md | grep -n "v2.6.2/FINALIZE"
输出：31:... 验证：`release/KangXiKai-v2.6.2/FINALIZE.json`）。
命令：test -e release/KangXiKai-v2.6.2/FINALIZE.json; echo $?
输出：1（v2.6.2 包内无 FINALIZE.json；实际有 gate-report-v262.json pass=true）
```

- **整改后证据**：

```text
命令：grep -n "v2.6.2/gate-report" CHANGELOG.md
输出：32:... 验证：`release/KangXiKai-v2.6.2/gate-report-v262.json`、`release/RELEASE-INVENTORY.tsv`）。
命令：test -e release/KangXiKai-v2.6.2/gate-report-v262.json; echo $?；python3 -c "import json;d=json.load(open('release/KangXiKai-v2.6.2/gate-report-v262.json'));print(d['version'],d['pass'])"
输出：0；2.6.2 True
时间：2026-12-18 19:36
```

- **回归测试**：`check.sh` 版本展示副本一致性 PASS；`check_links` 0 断链。
- **关联变更**：CHANGELOG 第 32 行；未改 v2.6.2 冻结发布记录。

### SELF-KX-1218-09（WORKFLOW §11 仍含失效撤包指令）

- **原问题与证据**（自审，`git show eea19e7:docs/WORKFLOW.md`）：

```text
命令：git show eea19e7:docs/WORKFLOW.md | grep -n "## 11"
输出：233:## 11. 立即执行的动作
（正文第 1 条：现有 release/ 里未签收的 v2.6.x 全部标记为 withdrawn，只保留 v2.5.8）
依据：当前 RELEASE-INVENTORY.tsv 已把 2.6.2/2.6.3/2.6.4 记为正式、finalized=True、gate_pass=True；该段是 2026-11-12 旧动作，照做会撤回正式包。
```

- **整改后证据**：

```text
命令：grep -n "## 11\|历史注记（2026-12-18 review-1218）" docs/WORKFLOW.md
输出：233:## 11. 立即执行的动作（2026-11-12 历史动作，已失效，不再执行）
      235:> 历史注记（2026-12-18 review-1218）：以下为 v2.6.2 前流程重构时的旧动作，已被 §10 版本策略与 `release/RELEASE-INVENTORY.tsv` 取代；v2.6.2/v2.6.3/v2.6.4 已是正式包，**不要**据此撤回。
时间：2026-12-18 19:36
```

- **回归测试**：`check.sh` SMOKE PASS；`check_links` 0 断链。
- **关联变更**：CHANGELOG 第 14 行；保留原文为历史记录。

### SELF-KX-1218-10（docs README “必读 5 个” vs 实列 6 个）

- **原问题与证据**（自审，`git show eea19e7:docs/README.md`）：

```text
命令：git show eea19e7:docs/README.md | grep -n "必读 5 个\|必读入口（6）"
输出：4:> ... 接手/审计者看下面「必读 5 个」；其余按需查。
      28:### A. 必读入口（6）
```

- **整改后证据**：

```text
命令：grep -n "必读 6 个\|必读入口（6）" docs/README.md
输出：4:> ...「必读 6 个」；其余按需查。
      28:### A. 必读入口（6）
时间：2026-12-18 19:36
```

- **回归测试**：`check_links` 0 断链；`check_drift` 0 项。
- **关联变更**：CHANGELOG 第 14 行。

## 4. 未闭环与豁免（继承，非本轮新增）

| 问题ID | 状态 | 卡点 | 计划完成 | 申请豁免？ |
|---|---|---|---|---|
| 继承 SA-01（P1）：tag v2.6.2/3/4 为 lightweight，非 annotated（VER-12） | 未整改（待业主） | 已发布 tag 受 VER-14/GIT-06 保护；按业主选择 A/B/C，本轮不移动/删除/重建 | 待 owner 书面裁定 | 否 |
| 继承 SA-05（P2）：`registry/releases.yaml` 无 kangxizidian 条目（REL-01） | 未整改（待业主/治理侧） | 治理仓只读；需 owner 确认签字后由治理侧补登记 | 待 owner / 治理侧 | 否 |
| 继承 SA-06（P2）：`docs/releases/v2.6.4/` 无 SHA256SUMS、发布说明缺“回滚/校验”段 | 未整改（冻结） | 发布后只读不补写；v2.6.5 发版前按 REL-01 三件套准备 | v2.6.5 发版前 | 否 |
| 继承 SA-08（P3）：历史提交作者/ trailer 不合 GIT-14 | 部分完成 | 历史不重写（GIT-06）；review-1214 起的提交已合规，本轮 `7ffbf2d`/`a4b5544` 与收口提交保持 `yiAgent` + trailer | 持续（后续提交） | 不适用 |
| 继承：D23 内容判据（P1 待 owner） | 未整改（待业主） | 需 owner 在“源墨保真度”与“维持 v2.5.8 差异披露”间书面选择 | 待 owner 书面裁定 | 否 |

> 豁免只能由审计方提出、业主批准，且 L0 不可豁免；未闭环 P0/P1 已如实披露阻塞原因、责任人与计划，不以“下轮再说”结案。本轮新增 P0/P1=0。

## 5. 残留风险与说明

- **未提交改动**：无；回执所在收口提交后 `git status --short` 为空。
- **环境差异**：本机 `work/` 输入与 `release/KangXiKai-v2.6.4/` 均在位；本轮未重跑 `font_build`/`fast_gate`/`release_gate`（不动业务代码/数据/发布包）；发布包仍为 2026-11-15 finalize 的 v2.6.4，`verify_release` 独立复核 PASS（38 files，zip sha `82dc5b…`）。
- **凭据/隐私**：`check_secrets --path /Users/wainshine/newAI/kangxizidian --history --fail-on high` → 0 未处置风险（含本回执后扫描 524 个文本文件、跳过 77 个、18 个 >1024KB 文本盲区已登记，未写成“全量已清”）；未使用 `--exclude`。
- **范围外发现**：`check_boundary --all` 基线含本仓 2 条历史 COD-11（`scripts/oneoff/deepseek_ocr_pages.py:14`、`scripts/reffont.py:33` 引用他仓 guangeti 绝对路径）；已在基线、属业务代码，本轮不改，留待治理/项目另行评估。
- **边界未变**：治理仓未改/未提交/未 push/未 tag/未改 registry；本仓未动 tag、`release/`、`work/` 数据、字体、业务代码；未 `pull`/`push`/`reset`/`checkout`/改历史；作者 `yiAgent`，body 带 `AI-Harness`/`AI-Model` trailer。
- **自审局限**：本回执由整改同一会话出具，属 L1 自审，不替代 L2 独立审计；子智能体只读复核只用于发现漂移线索，结论经主会话复算。

## 6. 验收记录（以治理侧 `reports/CURRENT.md` 与审计台账为准；ACCEPTANCE 仅历史）

| 复验项 | 做法 | 结果 |
|---|---|---|
| 抽查 SELF-KX-1218-01 | `grep -n "review-1218" AGENTS.md README.md docs/README.md audit/README.md CHANGELOG.md`；`check_handover` | 通过（不合格 0；本轮文档同步） |
| 抽查 SELF-KX-1218-02 | `find scripts -maxdepth 1 -name '*.py' \| wc -l`；`find scripts/oneoff -name '*.py' \| wc -l`；Python 清单比对 | 通过（31 / 33；missing_in_doc=[]） |
| 抽查 SELF-KX-1218-03 | `find audit/release-evidence -type f \| wc -l`；`python3` 读 5 份 gate-report | 通过（10 文件；5 个 pass=true） |
| 抽查 SELF-KX-1218-04 | `grep` 当前标记；`head -1 docs/VERSION-HISTORY.md`；读 v2.6.4 build_stats `cache_ver` | 通过（v2.6.4 / `6b61b824_…` / 17,014 文件） |
| 抽查 SELF-KX-1218-05 | `grep` PROJECT-STATE 新状态；读 `owner-freeze.json` | 通过 |
| 抽查 SELF-KX-1218-06 | 读 v2.6.3 `FINALIZE.json`；`shasum -a 256` 实际 TTF；`grep` 6,299 | 通过（r1 `2414847b…`；6,299） |
| 抽查 SELF-KX-1218-07 | `grep -c '^## E' docs/ERRATA.md`；`ls work/changesets/cs-*.json \| wc -l`；Python 文件名比对 | 通过（44 条 E；22 个 changeset；missing=[]） |
| 抽查 SELF-KX-1218-08 | `test -e release/KangXiKai-v2.6.2/gate-report-v262.json`；读 pass | 通过（exit 0；2.6.2 True） |
| 抽查 SELF-KX-1218-09 | `grep -n "## 11\|历史注记（2026-12-18 review-1218）" docs/WORKFLOW.md` | 通过 |
| 抽查 SELF-KX-1218-10 | `grep -n "必读 6 个\|必读入口（6）" docs/README.md` | 通过 |
| 复现证据有效性 | 命令在仓库根或治理仓根可独立运行；输出与回执一致；未依赖临时环境变量 | 通过 |
| 是否引入新问题 | `project_selfcheck --history --run-tests`；`audit_projects`；`bash scripts/check.sh`；`check_links`；`verify_release` | 无新增（audit_projects issues=0 P0=0 P1=0 P2=0；SMOKE PASS；0 断链；VERIFY PASS） |

**自检命令与摘要**：

```text
命令（修复前，开工 HEAD eea19e7 clean）：
GOV_PATH=/Users/wainshine/newAI/yiAgent python3 "$GOV_PATH/scripts/project_selfcheck.py" --project kangxizidian --repo "$PWD" --json
输出：{"result": "PASS", "head": "eea19e7", "dirty": false, "generated_at": "2026-12-18 19:28", ...}
      audit_projects exit=0 issues=0 P0=0 P1=0 P2=0
      audit_evidence_dir exit=0 无 evidence/ 目录
      check_handover exit=0 ✅ kangxizidian
      check_drift exit=0 ✅ 未发现文档漂移
      check_secrets exit=0 check_secrets: 0 项风险
      check_test_gate exit=0 ✅ kangxizidian: bash scripts/check.sh（未执行，--run 可验证）

命令（修复后，整改提交 7ffbf2d clean；--history --run-tests）：
cd /Users/wainshine/newAI/yiAgent && python3 scripts/project_selfcheck.py --project kangxizidian --run-tests --history --json
输出：{"result": "PASS", "head": "7ffbf2d", "dirty": false, "generated_at": "2026-12-18 19:36", ...}
      audit_projects exit=0 issues=0 P0=0 P1=0 P2=0
      audit_evidence_dir exit=0 无 evidence/ 目录
      check_handover exit=0 ✅ kangxizidian
      check_drift exit=0 ✅ 未发现文档漂移
      check_secrets exit=0 check_secrets: 0 项风险
      check_test_gate exit=0 — kangxizidian: bash scripts/check.sh → exit 0（SMOKE PASS: ...）

命令（a4b5544 clean，补正索引文件名后）：project_selfcheck --run-tests --history --json → result PASS（head a4b5544、dirty false；check_handover 提示 HANDOVER 未随最近提交刷新的 DOC-04 警告，已在收口提交刷新 HANDOVER 后消除）

其他门禁（2026-12-18 19:36–19:40）：
bash scripts/check.sh → SMOKE PASS（退出 0）
python3 scripts/check_secrets.py --path /Users/wainshine/newAI/kangxizidian --history --fail-on high → 0 未处置风险；524 文本、77 跳过、18 个 >1MB 盲区
python3 scripts/check_boundary.py --all --baseline registry/boundary-baseline.json → 基线 70｜新增 0｜已修复 0
.venv/bin/python scripts/verify_release.py ... → VERIFY PASS；files=38；zip sha 82dc5b344e796ccd8e46802f339af429129b65bba5ce7cc0e30785c491ccb732
python3 scripts/check_release.py --repo /Users/wainshine/newAI/kangxizidian → 退出 1：1 阻断（tag 非 annotated）+ 4 条警告（继承，见 §4）
.venv/bin/python -m py_compile $(find scripts -maxdepth 1 -name '*.py') → 退出 0
```

- 复验人：待治理侧/业主只读抽检（L2 另开；自审不替代 L2）｜复验日期：待定｜结论：待复验。
- 签字：不需要人工 md 签字；验收结论以 `reports/CURRENT.md` 当前记录与审计台账（`reports/audits/INDEX.md`）为准（AUD-27）；治理仓 ACCEPTANCE 台账仅历史，不再作为现行依据。
- 交付状态：整改提交 `7ffbf2d` + `a4b5544`；回执与 HANDOVER 收口提交为最终 HEAD（自指，以 `git log -1` 为准）；交付后 `git status --short` 为空。
