{ config, pkgs, ... }:

{
  home.packages = with pkgs; [
    # wl-clipboard
    # cliphist
    # grim
    # slurp
    # swappy
    # wf-recorder
    # libnotify
    # awww

    ripgrep
    fd
    eza
    bat
    fastfetch

    go
    bun

    # wget
    # curl
    # unzip
    # zip
    # file

    vscode
    zed-editor
    nautilus

    scrcpy
    wiremix
    # bluetui
    # swaylock-effects
    opencode
    brave
    blanket
  ];
}
