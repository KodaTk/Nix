{ inputs, ... }:

{
  imports = [
    ./common.nix
    ./niri.nix
    

    #packages:
    ./packages/common.nix
    ./packages/control.nix
    ./packages/media.nix
    ./packages/coding.nix
  ];

  home.stateVersion = "26.11";
}