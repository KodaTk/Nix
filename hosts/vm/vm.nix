
{pkgs,  ... }:

{
  # FOR VM TESTING OF CONFIG
  virtualisation.vmVariant = {
    virtualisation = {
      memorySize = 4096;
      cores = 4;
    };
  };

  virtualisation.vmVariant = {
    virtualisation.graphics = true;

    virtualisation.qemu.options = [
      "-vga none"
      "-device virtio-vga-gl"
      "-display gtk,gl=on"
      "-audiodev pa,id=audio0"
      "-device ich9-intel-hda"
      "-device hda-duplex,audiodev=audio0"
    ];
  };





  imports = [
    ../../modules/common/boot.nix
    ../../modules/common/packages.nix
    ../../modules/common/audio.nix
    ../../modules/desktop/sddm.nix
  ];

  programs.niri.enable = true;

  services.flatpak.enable = true;
  programs.appimage.enable = true;
  programs.appimage.binfmt = true;

  networking.hostName = "Konix-VM";

  time.timeZone = "Europe/Amsterdam";

  users.users.koda.ignoreShellProgramCheck = true;
  users.users.koda = {
    isNormalUser = true;
    description = "Koda";
    home = "/home/koda";
    shell = pkgs.fish;
    extraGroups = [ "wheel" "docker" "dialout" ]; # sudo
  };

  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  nixpkgs.config.allowUnfree = true;
  system.stateVersion = "26.11";

}
