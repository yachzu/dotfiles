{ config, pkgs, ... }:

{
  fonts.packages = with pkgs; [
    font-awesome
    noto-fonts-cjk-sans
    noto-fonts-color-emoji
    nerd-fonts.jetbrains-mono
    googlesans-code
    fraunces
    geist-font
    plus-jakarta-sans
  ];
  fonts.fontconfig.useEmbeddedBitmaps = true;
  fonts.fontconfig.defaultFonts.emoji = [ "Noto Color Emoji" ];
  fonts.fontconfig.defaultFonts.serif = [ "Fraunces" ];
  fonts.fontconfig.defaultFonts.sansSerif = [ "Plus Jakarta Sans" ];
  fonts.fontconfig.defaultFonts.monospace = [ "JetBrainsMono Nerd Font" ];
  # fonts.fontconfig.defaultFonts.monospace = [ "Google Sans Code" ];
}
