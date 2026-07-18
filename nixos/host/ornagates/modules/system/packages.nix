{ config, pkgs, inputs, ... }:

{
  environment.systemPackages = with pkgs; [
    git
    asusctl
    brightnessctl
    bibata-cursors
    adwaita-icon-theme
  ];

  virtualisation.docker = { enable = true; };
  services.asusd.enable = true;
  programs.rog-control-center.enable = true;
  services.power-profiles-daemon.enable = true;
  services.upower.enable = true;

  nixpkgs.config.allowUnfree = true;
}
