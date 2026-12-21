{ ... }:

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

      extraInstallCommands = ''
        mkdir -p /boot/EFI/BOOT
        cp /boot/EFI/NixOS-boot/grubx64.efi /boot/EFI/BOOT/BOOTX64.EFI
      '';
    };
  };
}
