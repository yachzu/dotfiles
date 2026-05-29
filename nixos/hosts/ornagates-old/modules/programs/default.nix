{ config, pkgs, ... }:

{
  imports = [
    ./asus.nix
    ./development.nix
    ./display-manager.nix
    ./packages.nix
    ./virtualisation.nix
  ];
}
