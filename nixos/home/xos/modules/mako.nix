{ config, pkgs, ... }:

{
  services.mako = {
    enable = false;
    settings = {
      background-color = "#252525";
      border-color = "#fff5d5";
      border-radius = 0;
      border-size = 2;
      padding = 10;
      text-color = "#fff5d5";
    };
  };
}
