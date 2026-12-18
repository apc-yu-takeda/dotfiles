{ pkgs, ... }:

{
  home = {
    username = "yu_takeda";
    homeDirectory = "/home/yu_takeda";
    stateVersion = "24.11";
    sessionVariables.EDITOR = "nvim";
    packages = with pkgs; [
      ripgrep
      fd
      bat
      eza
    ];
  };

  imports = [
    ./modules/neovim.nix
    ./modules/git.nix
    ./modules/shell.nix
    ./modules/dev.nix
  ];

  programs.home-manager.enable = true;
}
