{ pkgs, ... }:

{
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;

    theme = "${../../dotfiles/sddm/noctalia}";
    };

  environment.systemPackages = [
    pkgs.qt6.qt5compat
  ];
}