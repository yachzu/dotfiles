{ config, pkgs, ... }:

{
  users.users.xos = {
    isNormalUser = true;
    description = "xos";
    extraGroups = [
      "wheel"           # Sudo access
      "audio"           # Access to audio devices
      "video"           # Access to video devices
      "adbusers"	      # Access to ADB
      "networkmanager"  # Manage network
      # "docker"        # Docker access (if installed)
      # "libvirtd"      # KVM/QEMU access (if installed)
    ];
  };

  # Auto login feature (opsional, tidak recommended untuk keamanan)
  # services.xserver.displayManager.autoLogin = {
  #   enable = true;
  #   user = "xos";
  # };

  # Enable sudo without password (opsional, tidak recommended)
  # security.sudo.extraRules = [{
  #   users = [ "xos" ];
  #   commands = [
  #     {
  #       command = "ALL";
  #       options = [ "NOPASSWD" ];
  #     }
  #   ];
  # }];
}
