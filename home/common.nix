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

  programs.noctalia = {
    enable = true;

    settings = {
      
    };
  };

  home.stateVersion = "26.11";
}