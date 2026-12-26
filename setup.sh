#!/bin/bash
# dotfiles へのリンクを張る。何度実行しても同じ結果になる。
# すでにあるファイルやフォルダは消さずに、~/.dotfiles-backup/ へ移してから張る。
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BACKUP_DIR="$HOME/.dotfiles-backup/$(date +%Y%m%d-%H%M%S)"

OS="$(uname -s)"
case "$OS" in
    Linux|Darwin) ;;
    *)
        echo "Windows では setup.ps1 を使ってください。"
        exit 1
        ;;
esac

link() {
    local src="$1" dst="$2"
    if [ -L "$dst" ] && [ "$(readlink "$dst")" = "$src" ]; then
        echo "そのまま: $dst"
        return
    fi
    if [ -e "$dst" ] || [ -L "$dst" ]; then
        local saved="$BACKUP_DIR/${dst#"$HOME"/}"
        mkdir -p "$(dirname "$saved")"
        mv "$dst" "$saved"
        echo "退避: $dst -> $saved"
    fi
    mkdir -p "$(dirname "$dst")"
    ln -s "$src" "$dst"
    echo "リンク: $dst -> $src"
}

# 名前やメールは git に入れないので、なければひな形から作る
if [ ! -e "$DOTFILES_DIR/.gitconfig.local" ]; then
    if [ -f "$HOME/.gitconfig.local" ]; then
        cp "$HOME/.gitconfig.local" "$DOTFILES_DIR/.gitconfig.local"
    else
        cp "$DOTFILES_DIR/.gitconfig.local.example" "$DOTFILES_DIR/.gitconfig.local"
        echo "要編集: $DOTFILES_DIR/.gitconfig.local に名前とメールを書いてください"
    fi
fi

# ~/.config 配下
link "$DOTFILES_DIR/nvim" "$HOME/.config/nvim"
link "$DOTFILES_DIR/fish" "$HOME/.config/fish"
link "$DOTFILES_DIR/wezterm" "$HOME/.config/wezterm"
link "$DOTFILES_DIR/mise" "$HOME/.config/mise"
link "$DOTFILES_DIR/.config/git" "$HOME/.config/git"

# ~/ 直下
link "$DOTFILES_DIR/.gitconfig" "$HOME/.gitconfig"
link "$DOTFILES_DIR/.gitconfig.local" "$HOME/.gitconfig.local"
link "$DOTFILES_DIR/.gitignore" "$HOME/.gitignore"

echo "完了しました (OS: $OS)"
