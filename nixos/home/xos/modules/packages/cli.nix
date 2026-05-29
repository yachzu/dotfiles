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

    # wget
    # curl
    # unzip
    # zip
    # file
  ];
}
