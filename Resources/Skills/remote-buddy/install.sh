#!/bin/zsh
# 手动安装 remote-buddy skill 到 Claude Code 用户级目录。
# 仅在用户显式执行本脚本时写入，App 不会自动安装。
set -e
SRC="$(cd "$(dirname "$0")" && pwd)"
DEST="$HOME/.claude/skills/remote-buddy"

if [ -e "$DEST" ]; then
  echo "已存在 $DEST，未覆盖。需要更新请先自行备份后移除，再重新运行。"
  exit 0
fi

mkdir -p "$HOME/.claude/skills"
cp -R "$SRC" "$DEST"
echo "已安装到 $DEST"
