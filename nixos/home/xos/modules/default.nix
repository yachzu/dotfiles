{ config, pkgs, ... }:

{
  imports = [
    ./bash.nix
    ./dms.nix
    ./git.nix
    ./mako.nix
    ./packages.nix
    ./spotify.nix
    ./zen-browser.nix
  ];
}
