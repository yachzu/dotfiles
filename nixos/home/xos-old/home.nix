{ config, pkgs, inputs, ... }:

{
  imports = [
    ./modules
    inputs.dms.homeModules.dank-material-shell
    inputs.spicetify-nix.homeManagerModules.spicetify
  ];

  home.username = "xos";
  home.homeDirectory = "/home/xos";
  home.stateVersion = "26.05";

  # ===== XDG =====
  xdg = {
    userDirs = {
      enable = true;
      createDirectories = true;
      desktop = "${config.home.homeDirectory}/Desktop";
      documents = "${config.home.homeDirectory}/Documents";
      download = "${config.home.homeDirectory}/Downloads";
      music = "${config.home.homeDirectory}/Music";
      pictures = "${config.home.homeDirectory}/Pictures";
      videos = "${config.home.homeDirectory}/Videos";
    };
  };

#  # ===== DESKTOP SERVICES =====
#  # Polkit authentication agent for GUI privilege escalation
#  services.polkit-gnome.enable = true;
#
#  # Systemd user services
#  systemd.user.services.polkit-gnome-authentication-agent-1 = {
#    Unit = {
#      Description = "polkit-gnome-authentication-agent-1";
#      Wants = [ "graphical-session.target" ];
#      After = [ "graphical-session.target" ];
#    };
#    Install = {
#      WantedBy = [ "graphical-session.target" ];
#    };
#    Service = {
#      Type = "simple";
#      ExecStart = "${pkgs.polkit_gnome}/libexec/polkit-gnome-authentication-agent-1";
#      Restart = "on-failure";
#      RestartSec = 1;
#      TimeoutStopSec = 10;
#    };
#  };

  # ===== HOME MANAGER SELF-MANAGEMENT =====
  # Let Home Manager manage itself
  programs.home-manager.enable = true;
}
