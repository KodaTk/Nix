{ pkgs, ... }:

{
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;

    theme = "${../../dotfiles/sddm/noctalia}";

    extraPackages = with pkgs; [
      qt6.qt5compat
    ];
  };
}