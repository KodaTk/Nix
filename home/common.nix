{ inputs, ... }:

{
  imports = [
    ./fish.nix
    ./git.nix
    ./packages.nix
    ./niri.nix
  ];



  home.username = "koda";
  home.homeDirectory = "/home/koda";
  home.file.".face.png".source = ../dotfiles/images/face;
  home.file."Pictures/Wallpapers".source = ../dotfiles/images/wallpapers;

  home.stateVersion = "26.11";
}