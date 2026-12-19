
{pkgs,  ... }:

{
  # FOR VM TESTING OF CONFIG
  virtualisation.vmVariant = {
    virtualisation = {
      memorySize = 4096;
      cores = 4;
    };
  };



  imports = [
    ./pc-hardware.nix
    ../modules/common/boot.nix
  ];

  networking.hostName = "nixos";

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
