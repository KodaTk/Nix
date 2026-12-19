{ inputs, config, ... }:

{
  programs.noctalia = {
    enable = true;
    systemd.enable = true;
  };
}
