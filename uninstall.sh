#!/usr/bin/env bash
set -euo pipefail

root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
dest="${HOME:?请设置 HOME}/.agents/skills"

# 只移除指向当前仓库同名目录的链接。
for name in felix-agent-dispatch felix-committer; do
    link="$dest/$name"
    if [[ -L "$link" && $(readlink -- "$link") == "$root/$name" ]]; then
        unlink -- "$link"
        printf '已卸载 %s\n' "$link"
    fi
done
