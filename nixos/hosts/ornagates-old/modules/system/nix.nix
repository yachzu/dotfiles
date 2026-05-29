{ config, pkgs, ... }:

{
  # ===== NIX DAEMON CONFIGURATION =====
  nix = {
    settings = {
      experimental-features = [ "nix-command" "flakes" ];
      auto-optimise-store = true;

      # Binary caches for faster builds - SECURITY-FIRST APPROACH
      substituters = [
        "https://cache.nixos.org"
      ];
      
      trusted-public-keys = [
        "cache.nixos.org-1:6NCHdD59X431o0gWypbMrAURkbJ16ZPMQFGspcDShjY="
      ];

      # Build optimization
      cores = 0;  # Use all available cores
      max-jobs = "auto";
    };

    # Automatic garbage collection
    gc = {
      automatic = true;
      dates = "weekly";
      options = "--delete-older-than 7d";
    };

    # Minimize disk usage
    optimise = {
      automatic = true;
      dates = [ "weekly" ];
    };
  };

  # ===== KEYBOARD & MISC =====
  services.xserver.xkb.layout = "us";
  services.xserver.xkb.variant = "";

  # ===== UNFREE PACKAGES =====
  nixpkgs.config.allowUnfree = true;

  # ===== LOGGING & JOURNAL CONFIGURATION =====
  services.journald = {
    extraConfig = ''
      # Size-based limits - balanced for desktop use
      SystemMaxUse=500M
      SystemKeepFree=1G
      SystemMaxFileSize=50M
      SystemMaxFiles=100

      # Time-based retention - keep recent logs for troubleshooting
      MaxFileSec=14d
      MaxRetentionSec=30d

      # Rate limiting to prevent log flooding
      RateLimitInterval=30s
      RateLimitBurst=10000

      # Storage settings
      Storage=auto
      Compress=yes
      Seal=yes
    '';
  };
}