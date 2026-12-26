function fish_user_key_bindings --description 自分用のキー割り当て
    # fzf の標準のキーを先に入れて、下の割り当てを優先させる
    if type -q fzf_key_bindings
        fzf_key_bindings
    end

    bind \cf fzf_cd # フォルダを選んで移動
    bind \cl forward-char # 1文字右へ（候補の表示中は確定）
    bind \cd delete-char # 空の行で押してもシェルを閉じない
end
