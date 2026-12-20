{ ... }:

{
  networking.networkmanager.enable = true;
  networking.extraHosts = ''
  192.168.1.192 vaultwarden.home
  '';
}
