{ config, pkgs, ... }:

{
  users.users.xos = {
    isNormalUser = true;
    description = "xos";
    extraGroups = [
      "wheel"
      "audio"
      "video"
      "networkmanager"
      "docker"
    ];
  };
}
