function fzf_cd --description 'よく使うフォルダを fzf で選んで移動する'
    set -l dirs $HOME/.config
    if type -q ghq
        set -a dirs (ghq list --full-path)
    end
    set -a dirs $HOME/Documents/Github/*/ $HOME/Documents/Github/*/*/ $PWD/*/

    set -l choice (string trim --right --chars=/ -- $dirs | awk '!seen[$0]++' | fzf)
    if test -n "$choice"
        cd $choice
    end
    commandline -f repaint
end
