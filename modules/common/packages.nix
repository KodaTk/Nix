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
    mesa
    xwayland-satellite

    # For luks encryption disks
    cryptsetup

    #code packages
    wireguard-tools
    polkit_gnome

  ];
}