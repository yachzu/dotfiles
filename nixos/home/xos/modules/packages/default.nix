{ config, pkgs, ... }:

{
  imports = [
    ./app-gui.nix
    ./cli.nix
    ./dev.nix
    ./programs.nix
  ];
}
