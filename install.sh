#!/bin/sh
# Link this checkout to the current user's Codex skills directory.
set -eu

: "${HOME:?请先设置 HOME}"
root=$(CDPATH= cd -P "$(dirname "$0")" && pwd -P)
name=onti-project-docs-review
source_dir="$root/skills/$name"
skills="$HOME/.agents/skills"
target="$skills/$name"

if [ ! -r "$source_dir/SKILL.md" ] || [ ! -d "$source_dir/references" ] ||
   [ ! -d "$source_dir/assets/templates" ]; then
    echo "找不到完整的 Onti Skill，请在完整仓库中运行安装脚本。" >&2
    exit 1
fi

if [ -L "$target" ] && [ "$target" -ef "$source_dir" ]; then
    echo "Onti 已链接到 $source_dir"
elif [ -e "$target" ] || [ -L "$target" ]; then
    echo "$target 已存在，未覆盖。请先核对已有安装。" >&2
    exit 1
else
    mkdir -p "$skills"
    ln -s "$source_dir" "$skills/"
    echo "已安装 Onti 到 ${target}，源目录为 $source_dir"
fi

# Only retire a broken link created by this checkout's previous installer.
legacy="$skills/onti"
if [ -L "$legacy" ] && [ ! -e "$legacy" ] && [ "$(readlink "$legacy")" = "$root/skills/onti" ]; then
    unlink "$legacy"
    echo "已移除旧链接 $legacy"
fi
