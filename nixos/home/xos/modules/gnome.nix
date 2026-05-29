{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    gnome-calculator
    gnome-text-editor
    snapshot
  ];

  dconf.enable = true;
  
  services.gnome.gnome-keyring.enable = true;

  dconf.settings = {
    "org/gnome/mutter" = {
      experimental-features = [
        "scale-monitor-framebuffer" # Enables fractional scaling (125% 150% 175%)
        "variable-refresh-rate" # Enables Variable Refresh Rate (VRR) on compatible displays
        "xwayland-native-scaling" # Scales Xwayland applications to look crisp on HiDPI screens
        "autoclose-xwayland" # automatically terminates Xwayland if all relevant X11 clients are gone
      ];
    };
  };
}
