{ ... }:

# I have no idea if this works, the vm auto boots the system.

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
}
