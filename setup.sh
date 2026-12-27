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

# 使わなくなった場所のファイルを、消さずに退避する
retire() {
    local old="$1"
    if [ -e "$old" ] || [ -L "$old" ]; then
        mkdir -p "$BACKUP_DIR"
        mv "$old" "$BACKUP_DIR/"
        echo "退避: $old -> $BACKUP_DIR/"
    fi
}

# 名前やメールは git に入れないので、なければ前の場所かひな形から作る
GIT_LOCAL="$DOTFILES_DIR/.config/git/config.local"
if [ ! -e "$GIT_LOCAL" ]; then
    if [ -f "$DOTFILES_DIR/.gitconfig.local" ]; then
        cp "$DOTFILES_DIR/.gitconfig.local" "$GIT_LOCAL"
    elif [ -f "$HOME/.gitconfig.local" ]; then
        cp "$HOME/.gitconfig.local" "$GIT_LOCAL"
    else
        cp "$GIT_LOCAL.example" "$GIT_LOCAL"
        echo "要編集: $GIT_LOCAL に名前とメールを書いてください"
    fi
fi

# ~/.config 配下
link "$DOTFILES_DIR/nvim" "$HOME/.config/nvim"
link "$DOTFILES_DIR/fish" "$HOME/.config/fish"
link "$DOTFILES_DIR/wezterm" "$HOME/.config/wezterm"
link "$DOTFILES_DIR/mise" "$HOME/.config/mise"
link "$DOTFILES_DIR/.config/git" "$HOME/.config/git"

# git の設定は ~/.config/git にまとめたので、~/ 直下の古いものは退避する
# （~/.gitconfig が残っていると、git はそちらを優先する）
retire "$HOME/.gitconfig"
retire "$HOME/.gitconfig.local"
retire "$HOME/.gitignore"

echo "完了しました (OS: $OS)"
