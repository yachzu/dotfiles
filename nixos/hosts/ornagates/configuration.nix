{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./modules
  ];

  networking = {
    hostName = "ornagates";
  };

  system.stateVersion = "25.11";
}
