# Neovim Configuration

Neovim 0.11+ 向けの設定ファイル。プラグインマネージャーに [lazy.nvim](https://github.com/folke/lazy.nvim) を使用。

## ディレクトリ構成

```
nvim/
├── init.lua                     # 基本設定 + lazy.nvim 起動
├── lazyvim.json
└── lua/
    └── plugins/
        ├── init.lua             # プラグイン定義のエントリポイント
        ├── autopairs.lua        # 括弧・タグの自動ペア + autotag
        ├── bufferline.lua       # バッファタブバー
        ├── cmp.lua              # コード補完
        ├── colorizer.lua        # カラーコードのハイライト表示
        ├── colorscheme.lua      # カラースキーム (kanagawa / 全面背景透過)
        ├── comment.lua          # コメントトグル
        ├── conform.lua          # 自動フォーマッター
        ├── copilot.lua          # GitHub Copilot
        ├── dashboard.lua        # スタートダッシュボード
        ├── diffview.lua         # Git diff ビューア
        ├── emmet.lua            # Emmet 展開
        ├── flash.lua            # 高速ジャンプ移動
        ├── gitsigns.lua         # Git 変更マーカー
        ├── indent-blankline.lua # インデントガイド
        ├── mini-indentscope.lua # 現在スコープのアニメーション表示
        ├── lazygit.lua          # LazyGit 連携
        ├── lsp.lua              # LSP + Mason
        ├── lualine.lua          # ステータスライン
        ├── mini-ai.lua          # テキストオブジェクト拡張
        ├── mini-move.lua        # 行・選択範囲の移動
        ├── noice.lua            # UI 強化（コマンドライン・通知）
        ├── notify.lua           # リッチ通知ポップアップ
        ├── oil.lua              # ファイルエクスプローラー
        ├── persistence.lua      # セッション保存・復元
        ├── rainbow.lua          # 括弧のレインボーカラー
        ├── spectre.lua          # プロジェクト全体の検索＆置換
        ├── surround.lua         # 囲み文字の操作
        ├── telescope.lua        # ファジーファインダー
        ├── todo-comments.lua    # TODO/FIXME ハイライト
        ├── toggleterm.lua       # ターミナル
        ├── treesitter.lua       # シンタックスハイライト
        ├── trouble.lua          # エラー・警告一覧パネル
        └── which-key.lua        # キーマップガイド
```

## 基本設定 (init.lua)

| 設定 | 値 |
|------|-----|
| Leader キー | `Space` |
| インデント | 2スペース |
| 行番号 | 相対行番号 |
| クリップボード | システムと共有 |
| スワップファイル | 無効 |
| Undo 履歴 | ファイル保存 |

## キーマップ一覧

### ファイル操作

| キー | 機能 | プラグイン |
|------|------|-----------|
| `<Space>e` | ファイルエクスプローラーを開く | oil.nvim |
| `<Space>ff` | ファイル名で検索 | telescope |
| `<Space>fg` | ファイル内容を grep 検索 | telescope |
| `<Space>fw` | カーソル下の単語で grep 検索 | telescope |
| `<Space>fb` | バッファ一覧 | telescope |
| `<Space>fh` | ヘルプ検索 | telescope |
| `<Space>ft` | TODO/FIXME 一覧 | todo-comments |

### バッファ操作

| キー | 機能 | プラグイン |
|------|------|-----------|
| `Shift+h` | 前のバッファに移動 | bufferline |
| `Shift+l` | 次のバッファに移動 | bufferline |
| `<Space>bd` | 現在のバッファを閉じる | bufferline |

### 移動

| キー | 機能 | プラグイン |
|------|------|-----------|
| `s` + 文字 | 画面内の任意の場所にジャンプ | flash.nvim |
| `S` | treesitter ノード単位で選択 | flash.nvim |
| `Alt+j` | 現在行 / 選択範囲を下に移動 | mini.move |
| `Alt+k` | 現在行 / 選択範囲を上に移動 | mini.move |
| `Alt+h` | 現在行 / 選択範囲を左にインデント | mini.move |
| `Alt+l` | 現在行 / 選択範囲を右にインデント | mini.move |

### LSP

| キー | 機能 |
|------|------|
| `gd` | 定義に移動 |
| `gr` | 参照一覧 |
| `K` | ホバー情報（型・ドキュメント） |
| `<Space>rn` | リネーム |
| `<Space>ca` | コードアクション |
| `<Space>d` | 診断（エラー詳細）表示 |

### エラー・警告

| キー | 機能 | プラグイン |
|------|------|-----------|
| `<Space>xx` | プロジェクト全体のエラー・警告一覧 | trouble |
| `<Space>xf` | 現在のファイルのエラー・警告のみ | trouble |
| `<Space>xe` | 選択範囲を emmet で囲む | nvim-emmet |

### 囲み操作 (mini.surround)

| キー | 機能 |
|------|------|
| `sa` + モーション + 記号 | 囲みを追加（例: `saiw"` で単語を `"` で囲む） |
| `sd` + 記号 | 囲みを削除（例: `sd"` で `"` を削除） |
| `sr` + 旧 + 新 | 囲みを変更（例: `sr"'` で `"` → `'`） |

### コメント

| キー | 機能 |
|------|------|
| `gcc` | 現在行をコメントトグル |
| `gc` + モーション | 範囲をコメントトグル |
| Visual 選択 → `gc` | 選択範囲をコメントトグル |

### Git

| キー | 機能 | プラグイン |
|------|------|-----------|
| `<Space>gg` | LazyGit を起動 | lazygit.nvim |
| `<Space>gd` | Git diff を開く | diffview |
| `<Space>gh` | ファイルの Git 履歴 | diffview |
| `<Space>gq` | diff ビューを閉じる | diffview |

### 検索＆置換

| キー | 機能 | プラグイン |
|------|------|-----------|
| `<Space>sr` | プロジェクト全体の検索＆置換 | spectre |
| `<Space>sw` | カーソル下の単語で検索＆置換 | spectre |

### ターミナル

| キー | 機能 | プラグイン |
|------|------|-----------|
| `<Space>tt` | フローティングターミナル | toggleterm |
| `<Space>th` | 画面下に横分割ターミナル | toggleterm |
| `<Space>tv` | 画面右に縦分割ターミナル | toggleterm |
| `Ctrl+\` | ターミナルの表示/非表示トグル | toggleterm |

### セッション

| キー | 機能 | プラグイン |
|------|------|-----------|
| `<Space>qs` | 現在のディレクトリのセッションを復元 | persistence |
| `<Space>ql` | 最後のセッションを復元 | persistence |

### 補完 (Insert モード)

| キー | 機能 |
|------|------|
| `Ctrl+n` | 次の候補 |
| `Ctrl+p` | 前の候補 |
| `Enter` | 候補を確定 |
| `Ctrl+e` | 補完を閉じる |

## 対応言語 (LSP)

足りないものは、起動時に [mason.nvim](https://github.com/mason-org/mason.nvim) が入れる。
Ruby の solargraph だけは、mise が Ruby を入れるときに一緒に入れる（`mise/config.toml`）。Ruby の版を上げても、入れ直しは要らない。

| 言語 | LSP サーバー |
|------|-------------|
| HTML | html |
| CSS | cssls, cssmodules_ls |
| JavaScript / TypeScript | ts_ls, eslint |
| Vue | vue_ls（TypeScript の部分は ts_ls） |
| Astro | astro |
| Tailwind CSS | tailwindcss |
| Emmet | emmet_language_server |
| Rust | rust_analyzer |
| Python | pyright, ruff |
| Go | gopls |
| Ruby | solargraph |
| Lua | lua_ls |
| Bash / Zsh | bashls |
| JSON | jsonls |
| YAML | yamlls, docker_compose_language_service |
| TOML | taplo |
| Dockerfile | dockerls |
| Markdown | marksman |

## 自動フォーマッター (conform.nvim)

保存時に自動で実行される。

| 言語 | フォーマッター |
|------|---------------|
| JS / TS / HTML / CSS / JSON / YAML / Markdown | prettier |
| Lua | stylua |
| Python | ruff |
| Rust | rustfmt |
| Go | gofmt |

> prettier と stylua は `:MasonInstall prettier stylua` で入れる。ruff は LSP と一緒に入る。rustfmt と gofmt は言語に付いてくる

## 依存ツール

- [Neovim](https://neovim.io/) >= 0.11
- [tree-sitter-cli](https://github.com/tree-sitter/tree-sitter) >= 0.26.1 と C コンパイラー — 色付けの部品（パーサー）を入れるのに必要
- [ripgrep](https://github.com/BurntSushi/ripgrep) — telescope の grep 検索に必要
- [lazygit](https://github.com/jesseduffield/lazygit) — lazygit.nvim に必要
- 各フォーマッター（prettier, stylua 等）
