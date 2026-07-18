{ config, pkgs, ... }:

{
  imports = [
    ./system/audio.nix
    ./system/boot.nix
    ./system/font.nix
    ./system/locale.nix
    ./system/networking.nix
    ./system/nix.nix
    ./system/session.nix
    ./system/swap.nix
    ./system/users.nix
    ./system/packages.nix

    ./graphics/intel.nix
    ./graphics/nvidia.nix
  ];
}
