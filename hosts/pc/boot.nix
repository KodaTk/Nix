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
      efiSupport = true;

      theme = ../../dotfiles/grub/yorha;
      gfxmodeEfi = "2560x1440";

   #extraInstallCommands = ''
   #  ${pkgs.coreutils}/bin/mkdir -p /boot/EFI/BOOT
   #  ${pkgs.coreutils}/bin/cp -f /boot/EFI/NixOS-boot/grubx64.efi /boot/EFI/BOOT/BOOTX64.EFI
   #'';
    };
  };
}


# FIX:
# Compare the two files:
# sha256sum /boot/EFI/NixOS-boot/grubx64.efi /boot/EFI/BOOT/BOOTX64.EFI
# Copy them over:
# sudo cp -f /boot/EFI/NixOS-boot/grubx64.efi /boot/EFI/BOOT/BOOTX64.EFI