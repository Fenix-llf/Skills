#!/usr/bin/env bash
# 将仓库根目录下的 Skill 链接到当前用户的 Codex 技能目录。
set -euo pipefail

root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
dest="${HOME:?请设置 HOME}/.agents/skills"
pending=()

# 先检查所有目标，避免发现同名文件时已经安装了一部分。
for src in "$root"/felix-agent-dispatch "$root"/felix-role-*/; do
    src=${src%/}
    if [[ ! -f "$src/SKILL.md" ]]; then
        printf '未找到 Skill 入口 %s/SKILL.md\n' "$src" >&2
        exit 1
    fi
    link="$dest/${src##*/}"
    if [[ -L "$link" && $(readlink -- "$link") == "$src" ]]; then
        printf '已安装 %s\n' "$link"
    elif [[ -e "$link" || -L "$link" ]]; then
        printf '目标已存在，未覆盖 %s\n' "$link" >&2
        exit 1
    else
        pending+=("$src")
    fi
done

mkdir -p -- "$dest"
for src in "${pending[@]}"; do
    link="$dest/${src##*/}"
    ln -sT -- "$src" "$link"
    printf '已安装 %s -> %s\n' "$link" "$src"
done
