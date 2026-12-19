
{ pkgs, ... }:

{
  programs.fish = {
    enable = true;

    functions = {
      mkcd = ''
        mkdir -p $argv[1]
        cd $argv[1]
      '';
    };

    interactiveShellInit = ''
      set fish_greeting
    '';
  };

  home.packages = with pkgs; [
    fishPlugins.z
  ];
}
