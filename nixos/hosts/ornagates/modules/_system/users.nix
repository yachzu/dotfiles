{ config, pkgs, ... }:

{
  users.users.xos = {
    isNormalUser = true;
    description = "xos";
    extraGroups = [
      "wheel"
      "audio"
      "video"
      "adbusers"
      "networkmanager"
    ];
  };

  # Auto login feature (tidak recommended untuk keamanan)
  # services.xserver.displayManager.autoLogin = {
  #   enable = true;
  #   user = "xos";
  # };

  # Enable sudo without password (tidak recommended)
  # security.sudo.extraRules = [{
  #   users = [ "xos" ];
  #   commands = [
  #     {
  #       command = "ALL";
  #       options = [ "NOPASSWD" ];
  #     }
  #   ];
  # }]
}
