{ ... }:

{
  boot.loader.grub = {
    enable = true;
    theme = ../../dotfiles/grub/yorha-2560x1440;
    gfxmodeEfi = "2560x1440";
  };
}