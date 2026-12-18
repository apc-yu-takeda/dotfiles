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

  programs.starship = {
    enable = true;
    enableBashIntegration = true;
    # Tokyo Night プリセット(`starship preset tokyo-night`)。Nerd Font が必要
    settings = builtins.fromTOML (builtins.readFile ../config/starship.toml) // {
      command_timeout = 500;
    };
  };

  programs.zoxide = {
    enable = true;
    enableBashIntegration = true;
  };
}
