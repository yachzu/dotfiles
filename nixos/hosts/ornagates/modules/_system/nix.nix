{ config, pkgs, ... }:

{
  nix = {
    settings = {
      experimental-features = [ "nix-command" "flakes" ];
      auto-optimise-store = true;
      substituters = [ "https://cache.nixos.org" ];
      trusted-public-keys = [ "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY=" ];
      cores = 4;
      max-jobs = "auto";
    };
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 7d";
    };
    optimise = {
      automatic = true;
      dates = [ "weekly" ];
    };
  };

  nixpkgs.config.allowUnfree = true;

  services.journald = {
    extraConfig = ''
      SystemMaxUse=500M
      SystemKeepFree=1G
      SystemMaxFileSize=50M
      SystemMaxFiles=100
      MaxFileSec=14d
      MaxRetentionSec=30d
      RateLimitInterval=30s
      RateLimitBurst=10000
      Storage=auto
      Compress=yes
      Seal=yes
    '';
  };
}
