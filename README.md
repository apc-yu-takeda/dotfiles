# dotfiles

Nix flake + Home Manager による開発環境。Neovim / LazyGit / fzf / zoxide / ghq / starship。

## セットアップ

```sh
# 1. Nix をインストール(flakes 有効)
curl --proto '=https' --tlsv1.2 -sSf -L https://install.determinate.systems/nix | sh -s -- install

# 2. 適用
nix run home-manager/master -- switch --flake .#yu_takeda -b backup
```

以降は `home-manager switch --flake .#yu_takeda`。

## 構成

- `flake.nix` / `home.nix` — エントリポイント
- `modules/` — neovim, git(lazygit/gh/ghq), shell(fzf/zoxide/starship), dev(go/python/uv/bun)
- `config/nvim/` — LazyVim 設定(`~/.config/nvim` にリンク。clone 先は `~/dotfiles` 前提)

## 使い方

- `repo` — ghq のリポジトリを fzf で選んで cd
- `z <dir>` / `zi` — zoxide
- `lg` または nvim 内 `<space>gg` — lazygit
- `ghq get <url>` — `~/ghq` に clone
