{ pkgs, ... }:

{
  home.packages = with pkgs; [
    librewolf
    vscodium
    vesktop
    obsidian
    keepassxc
    krita
    alacritty
    pwvucontrol
    kdePackages.kdenlive
    libreoffice
    steam
    rnote
    blender
    freecad
    obs-studio
    kicad
  ];
}