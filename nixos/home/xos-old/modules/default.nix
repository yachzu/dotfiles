{ config, pkgs, ... }:

{
  imports = [
    ./bash.nix
    ./git.nix
    ./mako.nix
    ./packages.nix
    ./programs.nix
    ./spotify.nix
    ./zen-browser.nix
  ];
}
