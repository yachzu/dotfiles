{ config, pkgs, ... }:

{
  boot = {
    loader.systemd-boot.enable = true;
    loader.efi.canTouchEfiVariables = true;
    kernelPackages = pkgs.linuxPackages_latest;
    consoleLogLevel = 3;
    initrd.verbose = false;
    loader.timeout = 0;
    kernelParams = [
      "quiet"
      "splash"
      "boot.shell_on_fail"
      "udev.log_priority=3"
      "rd.systemd.show_status=auto"
    ];

    # Plymouth animation
    #  plymouth = {
    #  enable = true;
    #  theme = "splash";
    #  themePackages = with pkgs; [
    #    # By default we would install all themes
    #    (adi1090x-plymouth-themes.override {
    #      selected_themes = [ "splash" ];
    #    })
    #  ];
    #};
  };
}
