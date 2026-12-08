#!/usr/bin/env bash
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
RULES_DEST="$HOME/.gemini/config/rules"
METER_DIR="$HOME/Library/Application Support/AntigravityContextMeter"
CV_DIR="$HOME/.gemini/antigravity/scratch/antigravity-context-viewer"
WITH_LOCALIZATION=0

for arg in "$@"; do
  case "$arg" in
    --with-localization) WITH_LOCALIZATION=1 ;;
    -h|--help)
      echo "用法: ./install.sh [--with-localization]"
      echo "  默认: 仅安装全局规则到 $RULES_DEST"
      echo "  --with-localization: 同时写入简体中文免改盘汉化模板并安装 macOS 一键启动脚本"
      exit 0
      ;;
  esac
done

mkdir -p "$RULES_DEST"
for f in "$REPO_DIR"/rules/*.md; do
  cp "$f" "$RULES_DEST/$(basename "$f")"
  echo "[rules] 已安装 -> $RULES_DEST/$(basename "$f")"
done

if [ "$WITH_LOCALIZATION" -eq 1 ]; then
  mkdir -p "$METER_DIR"
  if [ -f "$METER_DIR/modules.json" ]; then
    cp "$METER_DIR/modules.json" "$METER_DIR/modules.json.bak"
    echo "[localization] 已备份原配置 -> $METER_DIR/modules.json.bak"
  fi
  cp "$REPO_DIR/localization/modules.zh-CN.example.json" "$METER_DIR/modules.json"
  echo "[localization] 已写入简体中文免改盘配置 -> $METER_DIR/modules.json"

  mkdir -p "$CV_DIR"
  cp "$REPO_DIR/localization/launch-all-plugins.command" "$CV_DIR/launch-all-plugins.command"
  chmod +x "$CV_DIR/launch-all-plugins.command"
  echo "[localization] 已安装一键 CDP 启动脚本 -> $CV_DIR/launch-all-plugins.command"
fi

echo "完成。"
