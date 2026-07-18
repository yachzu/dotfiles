{ config, pkgs, ... }:

{
  boot.consoleLogLevel = 0;
  boot.initrd.verbose = false;
  boot.kernelModules = [ "ntfs3" ];
  # boot.kernelPackages = pkgs.linuxPackages_latest;
  boot.kernelParams = [ "quiet" "nvme_core.default_ps_max_latency_us=5500" ];
  boot.loader.timeout = 3;
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.loader.systemd-boot.configurationLimit = 5;

  services.thermald.enable = true;
}
