{ pkgs, ... }:

{
  home.packages = with pkgs; [
    tor-browser
    qbittorrent
  ];
}