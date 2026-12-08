#!/usr/bin/env bash
set -euo pipefail

export PATH="/opt/homebrew/bin:/usr/local/bin:$HOME/.local/bin:$PATH"
CV_CLI="${ANTIGRAVITY_CONTEXT_VIEWER_CLI:-$HOME/.gemini/antigravity/scratch/antigravity-context-viewer/cli.js}"
PORT_FILE="$HOME/Library/Application Support/Antigravity/DevToolsActivePort"

echo "1/3 正在优雅退出当前 Antigravity（如正在运行）..."
osascript -e 'tell application "Antigravity" to quit' 2>/dev/null || true
for _ in $(seq 1 20); do
  if ! pgrep -f "Antigravity.app/Contents/MacOS/Antigravity$" >/dev/null 2>&1; then
    break
  fi
  sleep 0.5
done

echo "2/3 正在以 CDP 模式启动 Antigravity（自动激活所有 CDP Sidecar 插件）..."
open -a Antigravity --args --remote-debugging-port=0

echo "3/3 等待本地 CDP 端口就绪并启动 context-viewer 守护（含免改盘汉化与看板）..."
for _ in $(seq 1 30); do
  if [ -f "$PORT_FILE" ]; then
    break
  fi
  sleep 0.5
done

if [ -f "$CV_CLI" ]; then
  node "$CV_CLI" watch
else
  echo "未找到 antigravity-context-viewer：$CV_CLI"
  echo "可先克隆安装：git clone https://github.com/YL1N/antigravity-context-viewer.git \"$(dirname "$CV_CLI")\""
fi
