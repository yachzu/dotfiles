{ config, pkgs, ... }:

{
  # Ly display manager
  services.displayManager.ly.enable = true;

  # Niri session
  programs.niri.enable = true;

  # GNOME session
  services.desktopManager.gnome.enable = true;
  services.displayManager.gdm.enable = false;
  services.gnome.games.enable = false;
  services.gnome.rygel.enable = false;
  services.gnome.core-apps.enable = false;
  services.gnome.core-developer-tools.enable = false;

  environment.gnome.excludePackages = with pkgs; [
    gnome-tour
    gnome-user-docs
    gnome-color-manager
  ];

  # programs.dconf.profiles.user.databases = [
  #   {
  #     settings = {
  #       "org/gnome/mutter" = {
  #         experimental-features = [
  #           "scale-monitor-framebuffer" # Enables fractional scaling (125% 150% 175%)
  #           "variable-refresh-rate" # Enables Variable Refresh Rate (VRR) on compatible displays
  #           "xwayland-native-scaling" # Scales Xwayland applications to look crisp on HiDPI screens
  #           "autoclose-xwayland" # automatically terminates Xwayland if all relevant X11 clients are gone
  #         ];
  #       };
  #     };
  #   }
  # ];
}
