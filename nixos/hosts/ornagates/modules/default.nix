{ config, pkgs, ... }:

{
  imports = [
    # System
    ./_system/audio.nix
    ./_system/boot.nix
    ./_system/font.nix
    ./_system/locale.nix
    ./_system/networking.nix
    ./_system/nix.nix
    ./_system/session.nix
    ./_system/storage.nix
    ./_system/users.nix

    # Graphics
    ./_graphics/intel.nix
    ./_graphics/nvidia.nix

    # Programs
    ./_programs/asus.nix
    #./_programs/dms.nix
    ./_programs/environment.nix
    ./_programs/session.nix
    ./_programs/development.nix
    ./_programs/virtualisation.nix
  ];
}
