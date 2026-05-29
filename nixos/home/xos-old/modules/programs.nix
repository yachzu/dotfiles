{ config, pkgs, inputs, ... }:

{
  programs.firefox.enable = true; # Web browser
  programs.alacritty.enable = true; # Super+T in the default setting (terminal)
  programs.fuzzel.enable = true; # Super+D in the default setting (app launcher)
  #programs.swaylock.enable = true; # Super+Alt+L in the default setting (screen locker)
  programs.waybar.enable = true; # launch on startup in the default setting (bar)
  #services.swayidle.enable = true; # idle management daemon
  #services.polkit-gnome.enable = true; # polkit
  programs.dank-material-shell = {
    enable = true; # Dank Material Shell
    enableCalendarEvents = false; # Disable khal dependency
  };
}
