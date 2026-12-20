{ pkgs, ... }:

{
  home.packages = with pkgs; [
    dopamine
    imv
    vlc
    yt-dlp
  ];
}