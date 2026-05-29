{ config, pkgs, lib, ... }:

{
  # ===== XDG DESKTOP PORTAL =====
  xdg.portal = {
    enable = true;
    extraPortals = with pkgs; [
      xdg-desktop-portal
      xdg-desktop-portal-gtk
      #xdg-desktop-portal-wlr
      #xdg-desktop-portal-gnome
    ];
    xdgOpenUsePortal = true;
    # config.common.default = "wlr";
    # config.niri.default = lib.mkForce "wlr";
  };

  # ===== DBUS & FILE SYSTEM =====
  services = {
    dbus.enable = true;                    # DBUS for system communication
    gvfs.enable = true;                    # Virtual filesystem (trash, remote mounts)
    samba-wsdd.enable = false;              # Windows network discovery
  };

  # ===== UDISKS & UDEV RULES =====
  services.udisks2.enable = true;          # Disk management service
  # Hide "RESTORE" and "zramswap" partitions in Nautilus
  services.udev.extraRules = ''
    ENV{ID_FS_UUID}=="2E7879B778797F01", ENV{UDISKS_IGNORE}="1"
    ENV{ID_FS_UUID}=="5c20d848-6987-4eda-829c-11dffe62573e", ENV{UDISKS_IGNORE}="1"
  '';

  # ===== SECURITY & PAM =====
  security = {
    polkit.enable = true;                  # Privilege escalation
    pam.services.swaylock.enable = true;   # PAM for screen locker
  };

  # ===== GNOME KEYRING =====
  services.gnome.gnome-keyring.enable = false;

  # ===== WAYLAND ENVIRONMENT VARIABLES =====
  environment.sessionVariables = {
    # Electron & GTK apps
    NIXOS_OZONE_WL = "1";                 # Electron apps
    MOZ_ENABLE_WAYLAND = "1";              # Firefox

    # Qt5/Qt6
    QT_QPA_PLATFORM = "wayland";
    QT_WAYLAND_DISABLE_WINDOWDECORATION = "1";

    # SDL2
    SDL_VIDEODRIVER = "wayland";

    # Clutter (used by some apps)
    CLUTTER_BACKEND = "wayland";

    # XDG
    XDG_SESSION_TYPE = "wayland";
    XDG_CURRENT_DESKTOP = "niri";
    XDG_SESSION_DESKTOP = "niri";
  };
}
