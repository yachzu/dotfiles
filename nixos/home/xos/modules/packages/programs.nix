{ config, pkgs, ... }:

{
  programs.firefox.enable = true;
  programs.alacritty.enable = true;
  programs.fuzzel.enable = true;
  programs.waybar.enable = true;
  programs.zoxide.enable = true;
  programs.fzf.enable = true;
  programs.direnv.enable = true;
}
