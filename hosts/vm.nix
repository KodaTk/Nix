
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
 
  virtualisation.vmVariant = {
    virtualisation.graphics = true;

    virtualisation.qemu.options = [
      "-vga none"
      "-device virtio-vga-gl"
      "-display gtk,gl=on"
    ];
  };

  services.displayManager.ly.enable = true;



  imports = [
    ../modules/common/boot.nix
    ../modules/common/packages.nix
    ../modules/common/audio.nix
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
