{ pkgs, inputs, ... }:

{
  home.packages = with pkgs; [
    krita
    kdePackages.kdenlive
    blender
    freecad
    obs-studio
    kicad
    #bambu-studio
  ];
}
