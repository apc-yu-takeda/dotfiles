{ pkgs, ... }:

{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    viAlias = true;
    vimAlias = true;
    # LSP / ツール類は nvim の PATH にのみ追加される
    extraPackages = with pkgs; [
      gcc
      tree-sitter
      lua-language-server
      nil
      stylua
      nixpkgs-fmt
    ];
  };

  # 設定本体は ./config/nvim を ~/.config/nvim にリンクする
  xdg.configFile."nvim".source = ../config/nvim;
}
