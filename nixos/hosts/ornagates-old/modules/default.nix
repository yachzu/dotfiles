{ config, pkgs, ... }:

{
  imports = [
    ./graphics
    ./programs
    ./system
    ./users
  ];
}
