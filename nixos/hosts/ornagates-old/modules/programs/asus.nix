{ config, pkgs, ... }:

{
  environment = {
    systemPackages = with pkgs; [
      asusctl
    ];
  };

  services = {
    asusd.enable = true;
    upower.enable = true;                    # Battery information
    power-profiles-daemon.enable = true;     # Power management
  };

  programs = {
    rog-control-center.enable = true;
  };
}
