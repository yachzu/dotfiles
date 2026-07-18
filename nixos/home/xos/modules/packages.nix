{ config, pkgs, inputs, ... }:

let
  unstable = inputs.nixpkgs-unstable.legacyPackages.${pkgs.system};
in

{
  home.packages = with pkgs; ([
    # Apps
    blanket
    gnome-calculator
    gnome-text-editor
    google-chrome
    loupe
    nautilus
    snapshot
    # stirling-pdf-desktop

    # CLI
    bat
    eza
    fastfetch
    libnotify

    # Dev
    go
    gcc
    bun
    nodejs
  ]) ++ (with unstable; [
    opencode
    zed-editor
  ]);

  programs.fzf.enable = true;
  programs.fuzzel.enable = true;
  programs.zoxide.enable = true;
  programs.alacritty.enable = true;
  programs.firefox.enable = false;
  programs.waybar.enable = false;
  programs.direnv.enable = false;
}
