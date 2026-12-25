
{ pkgs, inputs, ... }:

{
  imports = [
    inputs.disko.nixosModules.disko
    ./disko.nix
    ./pc-hardware.nix
    ./nvidia.nix
    ./boot.nix
    ./swap.nix

    ../../modules/common/packages.nix
    ../../modules/common/firewall.nix
    ../../modules/common/bluetooth.nix
    ../../modules/common/audio.nix
    ../../modules/desktop/sddm.nix
    ../../modules/common/opentablet.nix
  ];

  programs.niri.enable = true;
  # for bambu lab btw.
  systemd.user.services.niri.enableDefaultPath = false;

  services.flatpak.enable = true;
  programs.appimage.enable = true;
  programs.appimage.binfmt = true;

  networking.hostName = "Konix-PC";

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
