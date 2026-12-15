#!/bin/bash
# 概念馆一键同步发布（跨平台薄壳：调 AGI共学笔记/scripts/site_sync.py sync 自动对齐计数并同步）
set -euo pipefail
REPO="$(cd "$(dirname "$0")" && pwd)"
VAULT="$(dirname "$REPO")"
PY=$(command -v python3 >/dev/null 2>&1 && python3 --version >/dev/null 2>&1 && echo python3 || echo python)
"$PY" "$VAULT/AGI共学笔记/scripts/site_sync.py" sync
cd "$REPO"
git add concepts index.html
if git diff --cached --quiet; then
  echo "没有变化，无需发布"
else
  git commit -m "概念馆同步：$(date +%Y-%m-%d\ %H:%M)"
  git push
  echo "已发布 -> https://sanglaoge.github.io/concepts/"
fi
