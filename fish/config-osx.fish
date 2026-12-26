# macOS だけの設定

set -gx PATH /opt/homebrew/bin /usr/local/bin $PATH

# -G は色付け、-p はフォルダ名の後ろに / を付ける
alias ls "ls -Gp"

# fzf のキー（Ctrl+R で履歴、Ctrl+T でファイル）。Intel Mac では /usr/local に入る
for prefix in /opt/homebrew /usr/local
    if test -f $prefix/opt/fzf/shell/key-bindings.fish
        source $prefix/opt/fzf/shell/key-bindings.fish
        break
    end
end
