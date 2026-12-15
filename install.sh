#!/bin/sh
# Link this checkout to the current user's Codex skills directory.
set -eu

: "${HOME:?请先设置 HOME}"
root=$(CDPATH= cd -P "$(dirname "$0")" && pwd -P)
source_dir="$root/skills/onti"
skills="$HOME/.agents/skills"
target="$skills/onti"

if [ ! -r "$source_dir/SKILL.md" ] || [ ! -d "$source_dir/references" ] ||
   [ ! -d "$source_dir/assets/templates" ]; then
    echo "找不到完整的 Onti Skill，请在完整仓库中运行安装脚本。" >&2
    exit 1
fi

if [ -L "$target" ] && [ "$target" -ef "$source_dir" ]; then
    echo "Onti 已链接到 $source_dir"
    exit 0
fi
if [ -e "$target" ] || [ -L "$target" ]; then
    echo "$target 已存在，未覆盖。请先核对已有安装。" >&2
    exit 1
fi

mkdir -p "$skills"
ln -s "$source_dir" "$skills/"
echo "已安装 Onti 到 ${target}，源目录为 $source_dir"
