# dotfiles

個人用の dotfiles リポジトリです。macOS / Linux / Windows に対応しています。

## 構成

| ディレクトリ / ファイル    | 説明                                                       |
| -------------------------- | ---------------------------------------------------------- |
| `fish/`                    | Fish shell の設定                                          |
| `nvim/`                    | Neovim の設定（lazy.nvim。[キーマップ一覧](nvim/README.md)） |
| `wezterm/`                 | WezTerm の設定（[キー一覧](wezterm/README.md)）            |
| `mise/`                    | 言語の版（Go / Node / Python / Ruby）                      |
| `Brewfile`                 | Homebrew で入れるツールの一覧                              |
| `.config/git/`             | Git の共通設定                                             |
| `.gitconfig`               | Git の設定とエイリアス                                     |
| `.gitconfig.local.example` | 名前とメールのひな形（実物の `.gitconfig.local` は git に入れない） |
| `.gitignore`               | グローバル gitignore                                       |

`~/.zshrc` などの zsh と bash の設定は、ここでは管理していません。

## セットアップ

### macOS / Linux

```bash
git clone <repo-url> ~/dotfiles
cd ~/dotfiles
brew bundle --file=Brewfile   # macOS のみ。先に Homebrew を入れておく
./setup.sh
mise install
```

- `setup.sh` は、設定ファイルの場所からこのリポジトリへリンクを張ります。何度実行しても同じ結果になります。
- すでにあるファイルは消さずに、`~/.dotfiles-backup/` へ移します。
- はじめて使う Mac では、`.gitconfig.local` に自分の名前とメールを書きます。
- API キーなどの秘密の値は、このリポジトリに書かないでください。

ログインシェルを fish に変えるときは、次を実行します。

```bash
echo /opt/homebrew/bin/fish | sudo tee -a /etc/shells
chsh -s /opt/homebrew/bin/fish
```

### Windows

PowerShell を管理者権限で開き、以下を実行します。

```powershell
git clone <repo-url> $env:USERPROFILE\dotfiles
cd $env:USERPROFILE\dotfiles
.\setup.ps1
```

## クロスプラットフォーム対応

Fish shell の設定は OS ごとに分岐しています。

| ファイル                   | 対象 OS                                |
| -------------------------- | -------------------------------------- |
| `fish/config.fish`         | 共通設定                               |
| `fish/config-osx.fish`     | macOS 固有 (Homebrew の PATH, fzf, ls) |
| `fish/config-linux.fish`   | Linux 固有 (fzf, ls --color)           |

WezTerm は `wezterm.target_triple` で macOS 固有の設定を分岐しています。

## ほかの人が作ったもの

`fish/` にあるプロンプト [tide](https://github.com/IlanCosman/tide) は MIT License です（[fish/LICENSE-tide.md](fish/LICENSE-tide.md)）。

WezTerm の設定は、[mozumasu さんの記事](https://zenn.dev/mozumasu/articles/mozumasu-wezterm-customization) を元にしています。

fish の設定は、[craftzdog さんの dotfiles](https://github.com/craftzdog/dotfiles) を参考にしています。
