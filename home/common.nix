{ inputs, ... }:

{
  imports = [
    inputs.noctalia.homeModules.default

    ./fish.nix
    ./git.nix
    ./packages.nix
    ./niri.nix
    ./noctalia.nix
  ];

  home.username = "koda";
  home.homeDirectory = "/home/koda";

  home.stateVersion = "26.11";
}