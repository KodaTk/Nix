{ pkgs, ... }:

{
  home.packages = with pkgs; [
    pwvucontrol
    blueman
  ];
}