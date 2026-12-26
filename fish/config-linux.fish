# Linux だけの設定

alias ls "ls --color=auto -p"

# fzf のキー。置き場所はディストリビューションで違う
for file in /usr/share/doc/fzf/examples/key-bindings.fish /usr/share/fzf/shell/key-bindings.fish
    if test -f $file
        source $file
        break
    end
end
