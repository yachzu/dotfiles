{ config, pkgs, lib, ... }:
{
  # ==================== XDG PORTAL ==================== #
  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal
      xdg-desktop-portal-gtk
      xdg-desktop-portal-wlr
    ];
    xdgOpenUsePortal = true;
    #config.common.default = "wlr";
    #config.niri.default = lib.mkForce "wlr";
  };
  
  # ==================== SESSION & AUTH ==================== #
  services = {
    # System services
    dbus.enable = true;
    gvfs.enable = true;
    thermald.enable = true;
    upower.enable = true;
    power-profiles-daemon.enable = true;
    gnome.gnome-keyring.enable = false;

    # Screen locking
    # screen-locking = {
    #   enable = false;
    #   lockTimeout = 1800;
    #   enableEarlyReturn = true;
    # };
    # logind = {
    #   enable = false;
    #   idleTimeout = 1800;
    #   idleAction = "lock";
    #   lidSwitch = "lock";
    #   lidSwitchDocked = "ignore";
    # };

    # Storage & disks
    udisks2.enable = true;
    udev.extraRules = ''
      ENV{ID_FS_UUID}=="2E7879B778797F01", ENV{UDISKS_IGNORE}="1"
      ENV{ID_FS_UUID}=="5c20d848-6987-4eda-829c-11dffe62573e", ENV{UDISKS_IGNORE}="1"
    '';
  };
  # ==================== SECURITY ==================== #
  security = {
    polkit.enable = true;
  };
  # ==================== ENVIRONMENT ==================== #
  environment.sessionVariables = {
    # Electron & GTK
    NIXOS_OZONE_WL = "1";
    MOZ_ENABLE_WAYLAND = "1";
    # Qt
    QT_QPA_PLATFORM = "wayland";
    QT_QPA_PLATFORMTHEME = "gtk3";
    QS_ICON_THEME = "Adwaita";
    QT_WAYLAND_DISABLE_WINDOWDECORATION = "1";
    # SDL & Clutter
    SDL_VIDEODRIVER = "wayland";
    CLUTTER_BACKEND = "wayland";
    # XDG / Desktop
    #XDG_SESSION_TYPE = "wayland";
    #XDG_CURRENT_DESKTOP = "niri";
    #XDG_SESSION_DESKTOP = "niri";
  };
}
