
{ ... }:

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
    };
  };

  # man idfk it worked somehow i hate ts
  system.activationScripts.efiFallbackPlaceholder = {
    text = ''
      mkdir -p /boot/EFI/BOOT
      touch /boot/EFI/BOOT/BOOTX64.EFI
    '';
    deps = [ "specialfs" ];
  };
}

