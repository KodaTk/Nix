{ pkgs, ... }:

{
  security.polkit.enable = true;
  environment.systemPackages = with pkgs; [

    #CLI TOOLS
    git
    wget
    curl
    tree
    btop
    neovim
    pciutils
    usbutils
    ffmpeg

    #code packages
    wireguard-tools
    bluez
    bluez-tools
    polkit_gnome

  ];
}