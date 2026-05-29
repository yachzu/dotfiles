{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    go
    bun
    gcc
  ];
}
