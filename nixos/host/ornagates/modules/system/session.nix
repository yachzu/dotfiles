{ config, pkgs, lib, ... }:
{
  services.displayManager.ly.enable = true;
  services.gvfs.enable = true;
  services.udev.extraRules = ''
    ENV{ID_FS_UUID}=="2E7879B778797F01", ENV{UDISKS_IGNORE}="1"
    ENV{ID_FS_UUID}=="5c20d848-6987-4eda-829c-11dffe62573e", ENV{UDISKS_IGNORE}="1"
  ''; # hide windows partition
  services.desktopManager.gnome.enable = false;
  services.displayManager.gdm.enable = false;
  services.gnome.games.enable = false;
  services.gnome.rygel.enable = false;
  services.gnome.core-apps.enable = false;
  services.gnome.gnome-keyring.enable = false;
  services.gnome.core-developer-tools.enable = false;
  environment.gnome.excludePackages = with pkgs; [ gnome-tour gnome-user-docs gnome-color-manager ];
  programs.niri.enable = true;
  security.polkit.enable = true;
  environment.sessionVariables = {
    NIXOS_OZONE_WL = "1";
    QT_QPA_PLATFORM = "wayland";
    QT_QPA_PLATFORMTHEME = "gtk3";
    QS_ICON_THEME = "Adwaita";
    SDL_VIDEODRIVER = "wayland";
    CLUTTER_BACKEND = "wayland";
  };
}
