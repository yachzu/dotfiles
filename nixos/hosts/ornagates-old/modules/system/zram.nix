{ config, pkgs, ... }:

{
  zramSwap = {
    enable = true;
    memoryPercent = 25;                     # 4 GiB
    algorithm = "lz4";                      # cepat & efisien
    priority = 10;                          # prioritas tinggi
    writebackDevice = "/dev/disk/by-uuid/5c20d848-6987-4eda-829c-11dffe62573e";
    #writebackThreshold = 75;
  };
  boot.kernel.sysctl = {
    "vm.swappiness" = 15;                  # prioritaskan RAM
    "vm.vfs_cache_pressure" = 50;          # pertahankan cache file
    "vm.dirty_ratio" = 15;                 # Start writeback at 15% dirty memory
    "vm.dirty_background_ratio" = 5;       # Background writeback at 5%
    "vm.page-cluster" = 3;                 # Faster swap operations
  };
}
