#!/usr/bin/env bash
# 康熙楷 TST-05 冒烟/锚点自检：只读、零网络、<60 秒；退出码 0=通过。
# 检查版本唯一源、A0 入口文档、HANDOVER 五段、.gitignore 关键层，以及（本机有包时）FINALIZE 绑定。
set -euo pipefail
cd "$(dirname "$0")/.."

python3 - <<'PY'
import json
import re
import sys
from pathlib import Path

root = Path.cwd()
fails: list[str] = []


def read(rel: str) -> str:
    path = root / rel
    try:
        return path.read_text(encoding="utf-8")
    except OSError as exc:
        fails.append(f"{rel}: 无法读取（{exc}）")
        return ""


version = read("VERSION").strip()
if not re.fullmatch(r"\d+\.\d+\.\d+", version):
    fails.append(f"VERSION 不是 SemVer（不带 v）：{version!r}")

required = [
    "README.md", "AGENTS.md", "HANDOVER.md", "CHANGELOG.md",
    "project.md", "CONTRACTS.md", "docs/README.md",
    "docs/DECISIONS.md", "audit/README.md",
]
for rel in required:
    if not (root / rel).exists():
        fails.append(f"缺少 A0 入口文件：{rel}")

# 版本展示副本必须与唯一源 VERSION 一致（VER-02/DOC-11）
if version:
    for rel in ("README.md", "project.md", "docs/README.md", "CONTRACTS.md", "CHANGELOG.md", "HANDOVER.md"):
        if version not in read(rel):
            fails.append(f"{rel} 未出现当前版本 {version}（展示副本漂移）")

handover = read("HANDOVER.md")
for section in ("状态快照", "待办", "决策与坑", "验证命令", "下一步第一个动作"):
    if section not in handover:
        fails.append(f"HANDOVER 缺段：{section}")

gitignore = read(".gitignore")
for pattern in ("work/", "release/", "*.pdf", ".env", ".venv/"):
    if pattern not in gitignore:
        fails.append(f".gitignore 缺模式：{pattern}")

import hashlib


def sha256_of(path: Path) -> str:
    digest = hashlib.sha256()
    with path.open("rb") as handle:
        for chunk in iter(lambda: handle.read(1 << 20), b""):
            digest.update(chunk)
    return digest.hexdigest()


# 本机存在 v2.6.4 发布包时，核对 FINALIZE 与版本/字体 sha/zip 的绑定；新 clone 无包则跳过。
# 包内 FINALIZE 是 in-package 凭证（无自证字段），包外 detached 才是权威；有 detached 时两者都校验。
in_package = root / f"release/KangXiKai-v{version}/FINALIZE.json"
detached = root / f"release/KangXiKai-v{version}.FINALIZE.json"
if in_package.exists() or detached.exists():
    finalize = detached if detached.exists() else in_package
    try:
        data = json.loads(finalize.read_text(encoding="utf-8"))
    except json.JSONDecodeError as exc:
        fails.append(f"FINALIZE.json 解析失败：{exc}")
    else:
        if data.get("version") != version:
            fails.append(f"FINALIZE.version={data.get('version')!r} != VERSION={version!r}")
        if not re.fullmatch(r"[0-9a-f]{64}", str(data.get("font_sha256", ""))):
            fails.append("FINALIZE.font_sha256 不是 64 位小写十六进制")
        if detached.exists():
            if data.get("sha_final_ok") is not True:
                fails.append("detached FINALIZE.sha_final_ok 不是 true")
            if data.get("zip_ok") is not True:
                fails.append("detached FINALIZE.zip_ok 不是 true")
            zip_path = root / f"release/KangXiKai-v{version}.zip"
            if zip_path.exists() and data.get("zip_sha256"):
                if sha256_of(zip_path) != data["zip_sha256"]:
                    fails.append(f"{zip_path.relative_to(root)} 的 sha256 与 detached FINALIZE.zip_sha256 不一致")
        elif data.get("record_scope") != "in-package":
            fails.append(f"包内 FINALIZE.record_scope={data.get('record_scope')!r}（应为 in-package）")
else:
    print(f"SKIP: release/KangXiKai-v{version}/ 不存在（未取得发布包；按 TST-05 可跳过）")

if fails:
    print("SMOKE FAIL")
    for index, message in enumerate(fails, 1):
        print(f"{index}. {message}")
    sys.exit(1)

print(f"SMOKE PASS: version={version}；A0 入口齐；HANDOVER 五段；.gitignore 关键层；FINALIZE 绑定（如有）")
PY
