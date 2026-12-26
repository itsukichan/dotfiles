# 共通の設定。OS ごとの違いは config-osx.fish と config-linux.fish に書く。
# この Mac だけの設定や秘密の値は、git に入らない config-local.fish に書く。

set -g fish_greeting
set -gx TERM xterm-256color
set -gx EDITOR nvim

set -l config_dir (status dirname)

# コマンドの検索先（下で足したものほど優先される）
set -gx GOPATH $HOME/go
set -gx PATH $GOPATH/bin $PATH

switch (uname)
    case Darwin
        source $config_dir/config-osx.fish
    case Linux
        source $config_dir/config-linux.fish
end

set -gx VOLTA_HOME $HOME/.volta
set -gx PATH $HOME/.cargo/bin $VOLTA_HOME/bin $PATH
fish_add_path $HOME/.antigravity-ide/antigravity-ide/bin $HOME/.antigravity/antigravity/bin
set -gx PATH $HOME/.local/bin $PATH

# 短い名前
alias g git
alias la "ls -A"
if type -q eza
    alias ll "eza --long --group --icons"
    alias lla "ll --all"
else
    alias ll "ls -l"
    alias lla "ls -lA"
end
if type -q nvim
    alias vim nvim
end

if test -f $config_dir/config-local.fish
    source $config_dir/config-local.fish
end

# node / python / go / ruby は mise でそろえる（PATH を足す行より後に置く）
if type -q mise
    if status is-interactive
        mise activate fish | source
    else
        fish_add_path --path --move $HOME/.local/share/mise/shims
    end
end
