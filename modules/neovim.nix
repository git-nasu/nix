{ config, pkgs, ... }:
{
  home.packages = with pkgs; [
    ripgrep
    fzf
    fd
    lua-language-server
    nil
    nixpkgs-fmt
    nodejs
  ];
  programs.neovim = {
    enable = true;
    viAlias = true;
    vimAlias = true;
  };
}
