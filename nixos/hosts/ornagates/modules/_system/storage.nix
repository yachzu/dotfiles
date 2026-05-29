{ config, pkgs, ... }:

{
  zramSwap = {
    enable = true;
    memoryPercent = 25;
    algorithm = "lz4";
    priority = 10;
    #writebackThreshold = 75;
    #writebackDevice = "/dev/disk/by-uuid/5c20d848-6987-4eda-829c-11dffe62573e";
  };
  
  boot.kernel.sysctl = {
    "vm.swappiness" = 15;
    "vm.vfs_cache_pressure" = 50;
    "vm.dirty_ratio" = 15;
    "vm.dirty_background_ratio" = 5;
    "vm.page-cluster" = 3;
  };
}
