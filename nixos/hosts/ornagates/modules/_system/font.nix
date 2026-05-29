{ config, pkgs, ... }:

{
  fonts = {
    packages = with pkgs; [
      font-awesome
      noto-fonts-cjk-sans
      noto-fonts-color-emoji
      nerd-fonts.jetbrains-mono
      googlesans-code
      fraunces
      geist-font
    ];

    fontconfig = {
      defaultFonts = {
        emoji = [ "Noto Color Emoji" ];
        serif = [ "Fraunces" ];
        sansSerif = [ "Geist" ];
        monospace = [ "JetBrains Mono" ];
        #monospace = [ "Google Sans Code" ];
      };
    };
  };
}
