{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    zed-editor
    nautilus
    scrcpy
    wiremix
    opencode
    blanket
    gnome-calculator
    gnome-text-editor
    snapshot
  ];
}
