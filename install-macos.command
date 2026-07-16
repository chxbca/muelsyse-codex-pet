#!/bin/zsh

set -eu

SCRIPT_DIR="${0:A:h}"
SOURCE_DIR="$SCRIPT_DIR/muelsyse"
CODEX_ROOT="${CODEX_HOME:-$HOME/.codex}"
TARGET_DIR="$CODEX_ROOT/pets/muelsyse"

if [[ ! -f "$SOURCE_DIR/pet.json" || ! -f "$SOURCE_DIR/spritesheet.webp" ]]; then
  echo "安装失败：脚本旁边缺少完整的 muelsyse 文件夹。"
  echo "请重新解压整个压缩包后再试。"
  read -r "?按回车键关闭窗口……"
  exit 1
fi

mkdir -p "$TARGET_DIR"
cp -f "$SOURCE_DIR/pet.json" "$TARGET_DIR/pet.json"
cp -f "$SOURCE_DIR/spritesheet.webp" "$TARGET_DIR/spritesheet.webp"

echo
echo "✓ 缪尔赛思宠物文件已安装到："
echo "  $TARGET_DIR"
echo
echo "接下来请在 Codex 中："
echo "  1. 打开设置中的 Pets / 宠物"
echo "  2. 进入 Custom pets / 自定义宠物"
echo "  3. 点击 Refresh / 刷新"
echo "  4. 选择‘缪尔赛思’"
echo
echo "本脚本没有修改你的其他 Codex 设置。"
read -r "?按回车键关闭窗口……"
