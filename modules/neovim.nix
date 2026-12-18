{ pkgs, config, ... }:

{
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    sideloadInitLua = true;
    viAlias = true;
    vimAlias = true;
    # LSP / ツール類は nvim の PATH にのみ追加される
    extraPackages = with pkgs; [
      gcc
      git
      curl
      unzip
      ripgrep
      fd
      lazygit
      tree-sitter
      lua-language-server
      nil
      stylua
      nixpkgs-fmt
    ];
  };

  # LazyVim は lazy-lock.json / lazyvim.json を書き込むため、store ではなく
  # リポジトリ直下を直接リンクする(clone 先が ~/dotfiles である前提)
  xdg.configFile."nvim".source =
    config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/dotfiles/config/nvim";
}
