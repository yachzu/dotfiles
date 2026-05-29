{ config, pkgs, ... }:

{
  environment = {
    systemPackages = with pkgs; [
      asusctl
    ];
  };

  services = {
    asusd.enable = true;
  };

  programs = {
    rog-control-center.enable = true;
  };
}
