{ config, pkgs, ... }:

{
  # ===== NVIDIA DRIVER CONFIGURATION =====
  services.xserver.videoDrivers = [ "nvidia" ];
  hardware.nvidia = {
    open = false;
    nvidiaSettings = true;
    modesetting.enable = true;
    package = config.boot.kernelPackages.nvidiaPackages.production;
    powerManagement = {
      enable = true;
      finegrained = true;
    };
    prime = {
      sync.enable = false;
      intelBusId = "PCI:0:2:0";
      nvidiaBusId = "PCI:1:0:0";
      offload = {
        enable = true;
        enableOffloadCmd = true;
      };
    };
  };


  # ===== KERNEL MODULES & PARAMETERS =====
  boot.kernelModules = [ "nvidia" "nvidia_modeset" "nvidia_uvm" "nvidia_drm" ];
  boot.kernelParams = [
    "nvidia-drm.modeset=1"
    "nvidia-drm.fbdev=1"
  ];
  # Blacklist nouveau driver
  boot.blacklistedKernelModules = [ "nouveau" ];


  # ===== NVIDIA ENVIRONMENT VARIABLES =====
  environment.sessionVariables = {
    # Wayland cursor fix
    WLR_NO_HARDWARE_CURSORS = "1";

    # NVIDIA hardware acceleration
    LIBVA_DRIVER_NAME = "nvidia";
    __GLX_VENDOR_LIBRARY_NAME = "nvidia";

    # GBM backend for Wayland
    GBM_BACKEND = "nvidia-drm";
  };


  # ===== NVIDIA SYSTEM PACKAGES =====
  environment.systemPackages = with pkgs; [
    nvtopPackages.full  # GPU monitoring
    vulkan-tools        # Vulkan testing tools
    mesa-demos          # OpenGL testing tools
  ];
  # NVIDIA offload wrapper script
  environment.shellAliases = {
    nvidia-offload = "env __NV_PRIME_RENDER_OFFLOAD=1 __GLX_VENDOR_LIBRARY_NAME=nvidia";
  };
}
