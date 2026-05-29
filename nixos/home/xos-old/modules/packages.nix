{ config, pkgs, ... }:

{
  # ===== PACKAGES =====
  # User-level packages: applications dan CLI tools yang digunakan oleh user
  # System-level packages (hardware drivers, udev rules) tetap di modules/packages/system.nix
  home.packages = with pkgs; [
    # ===== WAYLAND UTILITIES =====
    wl-clipboard      # Clipboard manager untuk Wayland
    cliphist          # Clipboard history
    grim              # Screenshot tool
    slurp             # Region selector
    swappy            # Screenshot annotation
    wf-recorder       # Screen recording
    awww              # Wallpaper daemon
    libnotify         # Notification support

    # ===== CLI UTILITIES (Modern alternatives) =====
    ripgrep           # Modern grep (rg)
    fd                # Modern find (fd)
    eza               # Modern ls (exa replacement)
    bat               # Modern cat with syntax highlighting
    fzf               # Fuzzy finder
    zoxide            # Smart cd command
    fastfetch         # System information (like neofetch but faster)
    btop              # Modern top (system monitor)

    # ===== CORE UTILITIES =====
    wget              # File downloader
    curl              # HTTP client
    unzip             # Archive tool
    zip               # Archive tool
    file              # File type detector

    # ===== PRODUCTIVITY =====
    vscode           # Code editor
    zed-editor		    # Code editor
    nautilus          # File manager

    # ===== MISC =====
    scrcpy            # Android screen mirroring
    wiremix           # PipeWire mixer (audio)
    bluetui           # Bluetooth TUI
    swaylock-effects  # Screen locker with effects
    opencode          # AI agent terminal
    brave             # Brave Browser
    blanket
    #snapshot          # Camera
    #mission-center    # System monitor
  ];
}
