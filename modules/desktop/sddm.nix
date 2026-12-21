{ pkgs, ... }:


let
  sddm-astronaut = (pkgs.sddm-astronaut.override {
    embeddedTheme = "japanese_aesthetic";  # or any other theme
    themeConfig = {
      # Customize colors and settings
      HeaderTextColor = "#d5c4a1";
      Background = "Backgrounds/wallpaper.png";
      # ... other theme configuration options
    };
  }).overrideAttrs (oldAttrs: {
    # Optional: Inject custom background image
    installPhase = oldAttrs.installPhase + ''
      chmod u+w $out/share/sddm/themes/sddm-astronaut-theme/Backgrounds/
      cp ${../../dotfiles/images/wallpapers/wallpaper.png} \
        $out/share/sddm/themes/sddm-astronaut-theme/Backgrounds/wallpaper.png
    '';
  });
in

let
  sddmWestonConfig = pkgs.writeText "sddm-weston.ini" ''
    [core]
    idle-time=0

    [output]
    name=HDMI-A-4
    mode=off

    [output]
    name=DP-3
    mode=2560×1440@144
  '';
in

{
  environment.systemPackages = [ sddm-astronaut ];
  
  services.displayManager.sddm = {
    enable = true;
    wayland = {
      enable = true;
      compositor = "weston";
    };
    
    settings.Wayland.CompositorCommand =
      "${pkgs.weston}/bin/weston --shell=kiosk -c ${sddmWestonConfig}";

    package = pkgs.kdePackages.sddm;
    extraPackages = with pkgs; [
      kdePackages.qtmultimedia # Required for video backgrounds/audio
    ];
    theme = "sddm-astronaut-theme";
  };
}