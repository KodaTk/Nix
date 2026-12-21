{ pkgs, ... }:

### Special config cuz whoever tf designed my motherboard doesnt know what theyre doing
# replaced grubx64.efi with bootx64.efi in the predictable location.

{
  boot.loader = {
    efi = {
      canTouchEfiVariables = true;
      efiSysMountPoint = "/boot";
    };

    grub = {
      enable = true;
      device = "nodev";
      splashImage = null;
      efiSupport = true;

      theme = ../../dotfiles/grub/yorha;
      gfxmodeEfi = "2560x1440";

   #extraInstallCommands = ''
   #  ${pkgs.coreutils}/bin/mkdir -p /boot/EFI/BOOT
   #  ${pkgs.coreutils}/bin/cp -f /boot/EFI/NixOS-boot/grubx64.efi /boot/EFI/BOOT/BOOTX64.EFI
   #'';
    };
  };

  console = {
    earlySetup = true;

    colors = [
      "111111" # black
      "a65c5c" # red
      "82917b" # green
      "a69a78" # yellow
      "71899b" # blue
      "92809b" # magenta
      "789b9b" # cyan
      "929292" # white

      "505050" # bright black
      "c77b7b" # bright red
      "a5b39c" # bright green
      "c9b991" # bright yellow
      "91aabd" # bright blue
      "b09ab9" # bright magenta
      "98baba" # bright cyan
      "dadada" # bright white
    ];
  };
}


# FIX:
# Compare the two files:
# sha256sum /boot/EFI/NixOS-boot/grubx64.efi /boot/EFI/BOOT/BOOTX64.EFI
# Copy them over:
# sudo cp -f /boot/EFI/NixOS-boot/grubx64.efi /boot/EFI/BOOT/BOOTX64.EFI