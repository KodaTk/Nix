{ pkgs, ... }:


let
  sddm-astronaut = (pkgs.sddm-astronaut.override {
    embeddedTheme = "purple_leaves";  # or any other theme

themeConfig = {
  # Wallpaper
  Background = "Backgrounds/wallpaper.png";
  DimBackground = "0.0";

  # Main text
  HeaderTextColor = "#dadada";
  DateTextColor = "#929292";
  TimeTextColor = "#eee4d2";

  # Background overlays
  FormBackgroundColor = "#0c0806";
  BackgroundColor = "#0c0806";
  DimBackgroundColor = "#0c0806";

  # Login fields
  LoginFieldBackgroundColor = "#17120f";
  PasswordFieldBackgroundColor = "#17120f";
  LoginFieldTextColor = "#dadada";
  PasswordFieldTextColor = "#dadada";

  # Icons and placeholders
  UserIconColor = "#c3a875";
  PasswordIconColor = "#c3a875";
  PlaceholderTextColor = "#929292";

  # Buttons
  LoginButtonTextColor = "#0c0806";
  LoginButtonBackgroundColor = "#c3a875";
  WarningColor = "#b87568";

  # System controls
  SystemButtonsIconsColor = "#dadada";
  SessionButtonTextColor = "#dadada";
  VirtualKeyboardButtonTextColor = "#dadada";

  # Dropdown menus
  DropdownTextColor = "#dadada";
  DropdownSelectedBackgroundColor = "#505050";
  DropdownBackgroundColor = "#17120f";

  # Selection and hover
  HighlightTextColor = "#0c0806";
  HighlightBackgroundColor = "#c3a875";
  HighlightBorderColor = "#c3a875";

  HoverUserIconColor = "#eee4d2";
  HoverPasswordIconColor = "#eee4d2";
  HoverSystemButtonsIconsColor = "#c3a875";
  HoverSessionButtonTextColor = "#c3a875";
  HoverVirtualKeyboardButtonTextColor = "#c3a875";
};

  }).overrideAttrs (oldAttrs: {
    # Optional: Inject custom background image
    installPhase = oldAttrs.installPhase + ''
      chmod u+w $out/share/sddm/themes/sddm-astronaut-theme/Backgrounds/
      cp ${../../dotfiles/images/wallpaper.png} \
        $out/share/sddm/themes/sddm-astronaut-theme/Backgrounds/wallpaper.png
    '';
  });
in

let
  sddmWestonConfig = pkgs.writeText "sddm-weston.ini" ''
    [core]
    idle-time=0

    [output]
    name=DP-3
    mode=2560x1440@144

    [output]
    name=HDMI-A-4
    mode=off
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