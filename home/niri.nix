{ pkgs, ... }:

{
  imports = [
    ./noctalia.nix
  ];

  xdg.configFile."niri/config.kdl" = {
    source = ../dotfiles/niri/config.kdl;
    force = true;
  };
}