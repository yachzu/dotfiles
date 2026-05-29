{ config, pkgs, inputs, ... }:

{
  imports = [
    ./modules

    inputs.dms.homeModules.dank-material-shell
    inputs.spicetify-nix.homeManagerModules.spicetify
  ];

  home.username = "xos";
  home.homeDirectory = "/home/xos";
  home.stateVersion = "26.05";

  programs.home-manager.enable = true;
}
