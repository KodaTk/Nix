{ pkgs, ... }:

{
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

    #code packages
    
  ];
}