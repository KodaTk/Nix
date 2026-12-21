{ inputs, ... }:

{
  imports = [
    ./common.nix
    ./niri.nix
    
    #packages:
    ./packages/common.nix
    ./packages/control.nix
    ./packages/coding.nix
    ./packages/media.nix
    ./packages/creative.nix
  ];

  home.stateVersion = "26.11";
}