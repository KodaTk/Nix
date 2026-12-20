{ pkgs, ... }:

{
  home.packages = with pkgs; [
    librewolf
    vesktop
    nautilus
    alacritty
  ];
}