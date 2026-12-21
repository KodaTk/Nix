{ pkgs, ... }:

{
  xdg.desktopEntries.codium = {
    name = "VSCodium";
    genericName = "Code Editor";
    exec = "${pkgs.vscodium}/bin/codium --ozone-platform=wayland %F";
    icon = "vscodium";
    terminal = false;
    type = "Application";
    categories = [ "Development" "IDE" ];
    mimeType = [ "text/plain" ];
  };
}