
{ pkgs, ... }:

let
  noctaliaTheme = pkgs.stdenvNoCC.mkDerivation {
    pname = "sddm-noctalia";
    version = "1.0";

    src = ../../dotfiles/sddm/noctalia;

    dontBuild = true;

    installPhase = ''
      mkdir -p $out/share/sddm/themes/noctalia
      cp -r $src/. $out/share/sddm/themes/noctalia/
    '';
  };
in
{
  services.displayManager.sddm = {
    enable = true;
    wayland.enable = true;

    theme = "${noctaliaTheme}/share/sddm/themes/noctalia";
  };

  environment.systemPackages = [
    noctaliaTheme
    pkgs.qt6.qt5compat
  ];
}
