{ pkgs, inputs, ... }:

{
  imports = [
    inputs.noctalia.homeModules.default
  ];

  programs.noctalia = {
    enable = true;
    systemd.enable = true;
  };

  xdg.configFile."niri/config.kdl" = {
    source = ../dotfiles/niri/config.kdl;
    force = true;
  };
}