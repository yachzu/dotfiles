{ config, pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./modules
  ];

  networking = {
    hostName = "ornagates";
  };

  hardware.enableRedistributableFirmware = true;

  system.stateVersion = "26.05";
}
