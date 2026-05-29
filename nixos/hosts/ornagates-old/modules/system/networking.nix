{ config, pkgs, ... }:

{
  networking = {
    #wireless.enable = true;
    networkmanager.enable = true;
    firewall.enable = true;
    firewall.allowedTCPPorts = [ 5555 ];
    #firewall.allowedUDPPorts = [ ... ];
  };

  # Bluetooth services
  hardware.bluetooth.enable = false;

  # Printing services
  # services.printing = {
  #   enable = true;
  #   Additional drivers
  #   drivers = with pkgs; [
  #     gutenprint
  #     hplip
  #     epson-escpr
  #     brlaser
  #   ];
  # };
}
