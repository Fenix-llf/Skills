#!/usr/bin/env bash
set -euo pipefail

root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
src="$root/felix-agent-dispatch"
dest="${HOME:?请设置 HOME}/.agents/skills"
link="$dest/felix-agent-dispatch"

if [[ ! -f "$src/SKILL.md" ]]; then
    printf '未找到 Skill 入口 %s/SKILL.md\n' "$src" >&2
    exit 1
fi
if [[ -L "$link" && $(readlink -- "$link") == "$src" ]]; then
    printf '已安装 %s\n' "$link"
    exit 0
fi
if [[ -e "$link" || -L "$link" ]]; then
    printf '目标已存在，未覆盖 %s\n' "$link" >&2
    exit 1
fi

mkdir -p -- "$dest"
ln -sT -- "$src" "$link"
printf '已安装 %s -> %s\n' "$link" "$src"
