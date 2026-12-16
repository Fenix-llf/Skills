#!/usr/bin/env bash
set -euo pipefail

root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
link="${HOME:?请设置 HOME}/.agents/skills/felix-agent-dispatch"

# 只移除指向当前仓库的链接。
if [[ -L "$link" && $(readlink -- "$link") == "$root/felix-agent-dispatch" ]]; then
    unlink -- "$link"
    printf '已卸载 %s\n' "$link"
fi
