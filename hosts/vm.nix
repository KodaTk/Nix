
{pkgs,  ... }:

{
  # FOR VM TESTING OF CONFIG
  virtualisation.vmVariant = {
    virtualisation = {
      memorySize = 4096;
      cores = 4;
    };
  };

  services.getty.autologinUser = "koda";


  imports = [
    ../modules/common/boot.nix
    ../modules/common/packages.nix
  ];

  networking.hostName = "Konix-VM";

  time.timeZone = "Europe/Amsterdam";

  users.users.koda = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
  };

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  programs.niri.enable = true;

  nixpkgs.config.allowUnfree = true;
  system.stateVersion = "26.11";

}
