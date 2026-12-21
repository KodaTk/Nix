{ pkgs, ... }:

{
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;

    theme = "${../../dotfiles/sddm/minimal}";

    extraPackages = with pkgs; [
      qt6.qtmultimedia
    ];
  };
}