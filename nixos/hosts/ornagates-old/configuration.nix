{ config, pkgs, ... }:

{
  imports = [
    # Hardware scan
    ./hardware-configuration.nix

    # All modules (system, services, drivers, desktop, etc.)
    ./modules
  ];

  networking = {
    hostName = "ornagates";
  };

  system.stateVersion = "25.11"; # dont change this value, it was generated when first install NixOS
}
