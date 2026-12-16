#!/usr/bin/env bash
set -euo pipefail

root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
dest="${HOME:?请设置 HOME}/.agents/skills"
pending=()

# 在创建链接之前检查全部目标，避免同名冲突造成部分安装。
for name in felix-agent-dispatch felix-committer; do
    src="$root/$name"
    link="$dest/$name"
    if [[ ! -f "$src/SKILL.md" ]]; then
        printf '未找到 Skill 入口 %s/SKILL.md\n' "$src" >&2
        exit 1
    fi
    if [[ -L "$link" && $(readlink -- "$link") == "$src" ]]; then
        printf '已安装 %s\n' "$link"
    elif [[ -e "$link" || -L "$link" ]]; then
        printf '目标已存在，未覆盖 %s\n' "$link" >&2
        exit 1
    else
        pending+=("$name")
    fi
done

mkdir -p -- "$dest"
for name in "${pending[@]}"; do
    ln -sT -- "$root/$name" "$dest/$name"
    printf '已安装 %s -> %s\n' "$dest/$name" "$root/$name"
done
