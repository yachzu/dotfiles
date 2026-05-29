{ config, pkgs, ... }:

{
  virtualisation.waydroid = {
    enable = false;
    #package = pkgs.waydroid-nftables;
  };

  # Enable Docker (if needed)
  # virtualisation.docker = {
  #   enable = true;
  #   enableOnBoot = true;
  # };

  # Enable Podman (if needed)
  # virtualisation.podman = {
  #   enable = true;
  #   dockerCompat = true;  # Alias docker to podman
  # };

  # Enable VirtualBox (if needed)
  # virtualisation.virtualbox.host = {
  #   enable = true;
  #   enableExtensionPack = true;
  # };

  # Enable libvirt/KVM (if needed)
  # virtualisation.libvirtd = {
  #   enable = true;
  #   qemu.ovmf.enable = true;  # UEFI support
  # };

  # programs.virt-manager.enable = true;  # GUI for KVM
}
