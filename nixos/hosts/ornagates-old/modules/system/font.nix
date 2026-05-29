{ config, pkgs, ... }:

{
  fonts = {
    packages = with pkgs; [
      font-awesome
      noto-fonts-cjk-sans # China, Japan, Korea font support
      noto-fonts-color-emoji
      nerd-fonts.jetbrains-mono
      googlesans-code
      fraunces
      geist-font
      nerd-fonts.geist-mono
      (google-fonts.override { fonts = [ "SpaceGrotesk" ]; })
    ];
    fontconfig = {
      useEmbeddedBitmaps = true;
      defaultFonts = {
        emoji = [ "Noto Color Emoji" ];
        serif = [ "Fraunces" ];
        sansSerif = [ "Geist" ];
        # monospace = [ "Google Sans Code" ];
        monospace = ["Jetbrains Mono"];
      };

      localConf = ''
        <match target="pattern">
          <test name="family"><string>Space Grotesk</string></test>
          <edit name="weight" mode="assign"><int>300</int></edit>
        </match>
      '';
    };
  };
}
