{ config, pkgs, lib, ... }:

let
  dotfiles = "${config.home.homeDirectory}/nixos-dotfiles/config";
  create_symlink = path: config.lib.file.mkOutOfStoreSymlink path;
  configs = {
    qtile = "qtile";
    nvim = "nvim";
    rofi = "rofi";
  };
in
{
  home.username = "nasu04";
  home.homeDirectory = "/home/nasu04";
  home.stateVersion = "25.05";
  programs.bash = {
    enable = true;
    shellAliases = {
      shut = "sudo shutdown -h now";
      update = "sudo nixos-rebuild switch --flake ~/nixos-dotfiles#nixos-btw";
      ll = "eza --icons --all --group-directories-first";
    };
    initExtra = "source ${./my-bash-function.sh}";
  };

  programs.git = {
    enable = true;
    userName = "nasu04";
    userEmail = "nasu04@icloud.com";
  };

  programs.zoxide = {
    enable = true;
    enableBashIntegration = true;
  };

  imports = [
    ./modules/neovim.nix
  ];


  # home.file.".config/qtile".source = ./config/qtile;
  # home.file.".config/nvim".source = ./config/nvim;
  # home.file.".config/rofi".source = ./config/rofi;

  # xdg.configFile."qtile" = {
  #   source = config.lib.file.mkOutOfStoreSymlink "/home/nasu04/nixos-dotfiles/config/qtile";
  #   recursive = true;
  # };
  #
  # xdg.configFile."nvim" = {
  #   source = config.lib.file.mkOutOfStoreSymlink "/home/nasu04/nixos-dotfiles/config/nvim";
  #   recursive = true;
  # };
  #
  # xdg.configFile."rofi" = {
  #   source = config.lib.file.mkOutOfStoreSymlink "/home/nasu04/nixos-dotfiles/config/rofi";
  #   recursive = true;
  # };

  xdg.configFile = builtins.mapAttrs
    (name: subpath: {
      source = create_symlink "${dotfiles}/${subpath}";
      recursive = true;
    })
    configs;

  home.packages = with pkgs; [
    gcc
    xclip
    rofi
    eza
    zoxide
    xwallpaper
  ];
}
