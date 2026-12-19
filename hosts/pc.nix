
{ pkgs, ... }:

{
  imports = [
    ./pc-hardware.nix
    ../modules/common/boot.nix
    ../modules/common/base.nix
  ];

  networking.hostName = "Konix";

  time.timeZone = "Europe/Amsterdam";

  environment.systemPackages = with pkgs; [
    git
    wget
    curl
  ];

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  system.stateVersion = "26.11";
}
