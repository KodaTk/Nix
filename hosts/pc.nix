
{ pkgs, ... }:

{
  imports = [
    ./pc-hardware.nix
    ../modules/common/boot.nix
    ../modules/common/packages.nix
  ];

  networking.hostName = "Konix";

  time.timeZone = "Europe/Amsterdam";

    users.users.koda = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    };

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  system.stateVersion = "26.11";
}
