{ config, pkgs, ... }:

{
  nix = {
    settings.experimental-features = [ "nix-command" "flakes" ];
    settings.max-jobs = "auto";
    gc.automatic = true;
    gc.dates = "weekly";
    gc.options = "--delete-older-than 7d";
    optimise.automatic = true;
    optimise.dates = [ "weekly" ];
  };
  system.autoUpgrade = {
    enable = false;
    allowReboot = false;
    dates = "weekly";
  };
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
