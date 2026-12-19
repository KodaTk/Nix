{ ... }:

{
  imports = [
    ./fish.nix
    ./git.nix
  ];

  home.username = "koda";
  home.homeDirectory = "/home/koda";

  home.stateVersion = "26.11";
}