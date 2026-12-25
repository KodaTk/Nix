{ pkgs, ... }:

{

  networking.networkmanager.enable = true;
  services.tailscale.enable = true;
  
  # --- firewall ---
  
  networking.firewall.enable = true;

  networking.firewall.allowedTCPPorts = [
    22
  ];

  networking.firewall.allowedUDPPorts = [];
  
}
