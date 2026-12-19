{ pkgs, ... }:

{
  home.packages = with pkgs; [
    librewolf
    vscodium
    vesktop
    obsidian
    keepassxc
    krita
    alacritty
    pwvucontrol
  ];
}