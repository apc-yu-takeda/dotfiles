{ ... }:

{
  programs.bash = {
    enable = true;
    shellAliases = {
      lg = "lazygit";
      v = "nvim";
      ls = "eza";
    };
    # ghq 管理下のリポジトリを fzf で選んで移動
    initExtra = ''
      repo() {
        local dir
        dir=$(ghq list --full-path | fzf --preview 'ls -1 {}') && cd "$dir"
      }
    '';
  };

  programs.fzf = {
    enable = true;
    enableBashIntegration = true;
    defaultCommand = "fd --type f --hidden --exclude .git";
    fileWidgetCommand = "fd --type f --hidden --exclude .git";
  };

  programs.zoxide = {
    enable = true;
    enableBashIntegration = true;
  };
}
