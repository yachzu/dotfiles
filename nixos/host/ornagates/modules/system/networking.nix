{ config, pkgs, ... }:

{
  networking.networkmanager.enable = true;
  networking.firewall.enable = true;
  networking.firewall.allowedTCPPorts = [ ];
  networking.firewall.allowedUDPPorts = [ ];
  hardware.bluetooth.enable = true;
  services.printing.enable = false;
  services.printing.drivers = with pkgs; [
    gutenprint
    hplip
    epson-escpr
    brlaser
  ];
}
