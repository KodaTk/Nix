{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    git
    wget
    curl
    tree
    btop
    neovim
    pciutils
    usbutils
  ];
}