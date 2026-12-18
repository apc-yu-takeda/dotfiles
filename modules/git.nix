{ pkgs, ... }:

{
  programs.git = {
    enable = true;
    settings = {
      init.defaultBranch = "main";
      ghq.root = "~/ghq";
    };
  };

  programs.lazygit.enable = true;
  programs.gh.enable = true;
  home.packages = [ pkgs.ghq ];
}
