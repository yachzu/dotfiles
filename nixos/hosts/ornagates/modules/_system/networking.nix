{ config, pkgs, ... }:

{
  # WIFI
  networking = {
    # wireless.enable = false;
    networkmanager.enable = true;
    firewall.enable = true;
    firewall.allowedTCPPorts = [ 5555 ];
    # firewall.allowedUDPPorts = [ ... ];
  };

  # Bluetooth
  hardware.bluetooth.enable = true;

  # Printing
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
