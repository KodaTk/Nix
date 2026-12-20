{ pkgs, ... }:

{

  networking.networkmanager.enable = true;
  
  # --- firewall ---
  
  networking.firewall.enable = true;

  networking.firewall.allowedTCPPorts = [
    22
  ];

  networking.firewall.allowedUDPPorts = [];
  
}
