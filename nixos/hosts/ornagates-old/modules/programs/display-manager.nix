{ config, pkgs, ... }:

{
  # services.greetd = {
  #   enable = true;
  #   settings = {
  #     default_session = {
  #       command = "${pkgs.tuigreet}/bin/tuigreet --time --asterisks --remember --remember-session --theme border=red";
  #       user = "greeter";
  #     };
  #   };
  # };

  services.displayManager.ly.enable = true;
}
