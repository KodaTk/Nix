{ pkgs, ... }:

let
  astronaut = pkgs.sddm-astronaut.overrideAttrs (old: {
    postInstall = (old.postInstall or "") + ''
      cp ${../../dotfiles/sddm/theme.conf} $out/share/sddm/themes/sddm-astronaut-theme/Configs/theme.conf
    '';
  });
in
{
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;
    package = pkgs.kdePackages.sddm;
    theme = "sddm-astronaut-theme";

    extraPackages = [
      astronaut
      pkgs.kdePackages.qtmultimedia
      pkgs.kdePackages.qtsvg
      pkgs.kdePackages.qtvirtualkeyboard
    ];
  };
}