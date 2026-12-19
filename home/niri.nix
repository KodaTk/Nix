{ ... }:

{
  programs.noctalia = {
    enable = true;

    settings = {
      
    };
  };
  
  programs.niri = {
    enable = true;

    settings = {
      spawn-at-startup = [
        {
          command = [ "noctalia" ];
        }
      ];
    };
  };
}