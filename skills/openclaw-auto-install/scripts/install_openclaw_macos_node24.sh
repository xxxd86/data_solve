#!/usr/bin/env bash
set -euo pipefail

log() { printf "\n[%s] %s\n" "$1" "$2"; }

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "ERROR: 该脚本仅支持 macOS (Darwin)。当前系统：$(uname -s)"
  exit 2
fi

if ! command -v brew >/dev/null 2>&1; then
  echo "ERROR: 未检测到 Homebrew，请先安装 Homebrew。"
  exit 3
fi

log STEP "安装 Node.js 24"
brew install node@24

log STEP "链接 node@24"
brew link node@24 --force || true

NODE_V="$(node --version 2>/dev/null || true)"
NPM_V="$(npm --version 2>/dev/null || true)"

if [[ ! "$NODE_V" =~ ^v24\. ]]; then
  log FIX "检测到 Node 版本不是 v24，执行修复链接"
  brew unlink node@20 >/dev/null 2>&1 || true
  brew unlink node@22 >/dev/null 2>&1 || true
  brew link node@24 --force --overwrite
  NODE_V="$(node --version)"
  NPM_V="$(npm --version)"
fi

log INFO "node --version => $NODE_V"
log INFO "npm --version  => $NPM_V"

if [[ ! "$NODE_V" =~ ^v24\. ]]; then
  echo "ERROR: Node 仍不是 v24.x.x，请检查 brew link 状态。"
  exit 4
fi

log STEP "安装 OpenClaw"
npm install -g openclaw

log INFO "openclaw --version"
openclaw --version

cat <<'TXT'

下一步请手动执行：
1) openclaw setup
2) openclaw server
3) 浏览器访问 http://127.0.0.1:18789/

如需诊断：
DEBUG=* openclaw server
TXT
