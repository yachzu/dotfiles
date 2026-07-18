{ config, pkgs, inputs, ... }:

{
  programs.dank-material-shell = {
    enable = true;
    enableVPN = false;
    enableDynamicTheming = true;
    enableClipboardPaste = true;
    enableCalendarEvents = false;
    enableAudioWavelength = true;
    enableSystemMonitoring = true;

    systemd = {
      enable = true;
      restartIfChanged = false;
    };
  };
}
