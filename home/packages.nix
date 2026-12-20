{ pkgs, ... }:

{
  home.packages = with pkgs; [

    librewolf
    tor-browser
    qbittorrent
    nautilus
    dopamine
    vscodium
    gedit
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

    prismlauncher
    blueman

    imv
    vlc
    yt-dlp
  ];
}