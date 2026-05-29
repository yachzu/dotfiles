{ config, pkgs, ... }:

{
  # System-level packages: only tools that need root, udev rules, or hardware access
  # User-level packages moved to home/xos/packages.nix
  environment.systemPackages = with pkgs; [
    # ===== HARDWARE & SYSTEM UTILITIES =====
    #lshw                 # Hardware information
    #pciutils             # PCI utilities
    #usbutils             # USB utilities
    ntfs3g               # NTFS support
    brightnessctl        # Brightness control (needs udev rules)

    # ===== ANDROID TOOLS (requires udev rules) =====
    android-tools

    # ===== SESSION & COMPATIBILITY =====
    xwayland-satellite   # XWayland compatibility layer

    # ===== SYSTEM-WIDE THEMES & ICONS =====
    bibata-cursors       # Default cursor theme (system-wide)
    adwaita-icon-theme   # GNOME icon theme (fallback)
  ];

  # ===== SYSTEM SERVICES =====
  services.flatpak.enable = false;                  # Flatpak support
  #services.power-profiles-daemon.enable = true;     # Power management
  #services.upower.enable = true;                    # Battery information

  # ===== WINDOW MANAGER =====
  programs.niri.enable = true;                      # Enable Niri WM
}
