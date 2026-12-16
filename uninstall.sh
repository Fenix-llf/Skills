#!/usr/bin/env bash
# 仅移除指向本仓库同名目录的链接，保留其他安装和源码。
set -euo pipefail

root=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)
dest="${HOME:?请设置 HOME}/.agents/skills"

# 直接比较链接内容，即使某个角色的源码目录已经移除也可卸载。
for link in "$dest"/felix-agent-dispatch "$dest"/felix-role-*; do
    [[ -L "$link" ]] || continue
    if [[ $(readlink -- "$link") == "$root/${link##*/}" ]]; then
        unlink -- "$link"
        printf '已卸载 %s\n' "$link"
    fi
done
