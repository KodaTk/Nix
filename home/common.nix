{ inputs, ... }:

{
  imports = [
    ./fish.nix
    ./git.nix

    ./desktop-entries/common.nix
  ];

  home.username = "koda";
  home.homeDirectory = "/home/koda";
  
  home.file = {
    ".face.png" = {
      source = ../dotfiles/images/face;
    };

    "Pictures/Wallpapers" = {
      source = ../dotfiles/images/wallpapers;
      recursive = true;
    };
  };
}