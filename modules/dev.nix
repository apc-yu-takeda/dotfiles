{ pkgs, ... }:

{
  home.packages = with pkgs; [
    go
    gopls
    python3
    uv
    ruff
    pyright
    bun
  ];

  home.sessionPath = [ "$HOME/go/bin" ];
}
