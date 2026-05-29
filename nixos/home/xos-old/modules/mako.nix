{ config, pkgs, ... }:

{
  # ===== MAKO NOTIFICATIONS =====
  services.mako = {
    enable = true;
    settings = {
      background-color = "#252525";
      border-color = "#fff5d5";
      border-radius = 0;
      border-size = 2;
      padding = 10;
      text-color = "#fff5d5";
      #default-timeout = 5000; # 5 detik
    };
  };
}
