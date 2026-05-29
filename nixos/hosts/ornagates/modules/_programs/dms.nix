{ config, pkgs, inputs, ... }:

{
  programs.dms-shell = {
    enable = true;

    systemd = {
      enable = true;
      restartIfChanged = true;
    };

    enableVPN = false;
    enableDynamicTheming = true;
    enableClipboardPaste = true;
    enableCalendarEvents = false;
    enableAudioWavelength = false;
    enableSystemMonitoring = false;

    #quickshell.package = inputs.dms.packages.${pkgs.stdenv.hostPlatform.system}.quickshell;
  };

  # systemd.user.services.dms = {
  #   # Perbaikan Error: Gunakan wantedBy (huruf kecil) di level utama
  #   wantedBy = [ "graphical-session.target" ];

  #   unitConfig = {
  #     Description = "Dank Material Shell";
  #     After = [ "niri.service" "graphical-session.target" ];
  #     Wants = [ "graphical-session.target" ];
  #     PartOf = [ "graphical-session.target" ];
  #   };

  #   serviceConfig = {
  #     Environment = [
  #       "PATH=/run/current-system/sw/bin:/run/wrappers/bin:/nix/profile/bin"
  #       "WAYLAND_DISPLAY=wayland-1"
  #       "XDG_SESSION_TYPE=wayland"
  #     ];
  #     # Tunggu socket wayland-1 muncul (max delay per loop 0.1s)
  #     ExecStartPre = "${pkgs.bash}/bin/bash -c 'until [ -S $XDG_RUNTIME_DIR/wayland-1 ]; do sleep 0.1; done'";
  #     Restart = "on-failure";
  #     RestartSec = "1s";
  #   };
  # };
}
