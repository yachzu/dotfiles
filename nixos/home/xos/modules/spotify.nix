{ config, pkgs, inputs, ... }:

let
  spicetify = inputs.spicetify-nix.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in
{
  programs.spicetify = {
    enable = true;
    theme = spicetify.themes.text;
    #colorScheme = "Gruvbox";

    enabledExtensions = with spicetify.extensions; [
      adblock
      hidePodcasts
      shuffle
      keyboardShortcut
    ];
    enabledSnippets = with spicetify.snippets; [
        ''
          :root {
            --font-family: 'Geist', sans-serif;
          }
          body, html, .Root__main-view, .main-type-t7 {
            font-family: 'Geist', sans-serif;
          }
        ''
    ];
    # enabledSnippets = with spicetify.snippets; [
    #     ''
    #       :root {
    #         --font-family: 'Space Grotesk', sans-serif;
    #       }
    #       body, html, .Root__main-view, .main-type-t7 {
    #         font-family: 'Space Grotesk', sans-serif;
    #       }
    #     ''
    # ];

    ## Custom color scheme [Retro]
    #customColorScheme = {
    #  accent              = "ffffff";
    #  accent-active       = "a6a6a6";
    #  accent-inactive     = "000000";
    #  banner              = "003711";
    #  border-active       = "847b62";
    #  border-inactive     = "000000";
    #  header              = "000000";
    #  highlight           = "ffffff";
    #  main                = "FFF5CA";
    #  notification        = "000000";
    #  notification-error  = "f80000";
    #  subtext             = "000000";
    #  text                = "000000";
    #};
  };
}
