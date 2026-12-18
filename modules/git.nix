{ pkgs, ... }:

{
  programs.git = {
    enable = true;
    extraConfig = {
      init.defaultBranch = "main";
      ghq.root = "~/ghq";
    };
  };

  programs.lazygit.enable = true;
  programs.gh.enable = true;
  home.packages = [ pkgs.ghq ];
}
