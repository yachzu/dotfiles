{ config, pkgs, ... }:

{
  imports = [
    ./bash.nix
    ./dank-material-shell.nix
    ./git.nix
    ./mako.nix
    ./packages
    #./programs.nix
    ./spotify.nix
    ./zen-browser.nix
  ];
}
