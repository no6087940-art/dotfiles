#!/usr/bin/env bash
set -e

# 脚本所在目录（dotfiles 仓库根目录）
DOTFILES="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

link() {
    local src="$DOTFILES/$1"
    local dst="$HOME/$2"

    # 目标已存在且不是软链接 → 备份
    if [ -e "$dst" ] && [ ! -L "$dst" ]; then
        mv "$dst" "$dst.bak"
        echo "备份 $dst -> $dst.bak"
    fi

    ln -sfn "$src" "$dst"
    echo "链接 $dst -> $src"
}

link bashrc     .bashrc
link tmux.conf  .tmux.conf
link vimrc      .vimrc
link gitconfig  .gitconfig