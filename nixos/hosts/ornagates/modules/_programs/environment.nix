{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    ntfs3g
    brightnessctl
    android-tools
    xwayland-satellite
    bibata-cursors
    adwaita-icon-theme
  ];
}
