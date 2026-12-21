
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

}

