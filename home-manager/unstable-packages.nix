{ pkgs-unstable, ... }:

{
  home.packages = with pkgs-unstable; [
    firefox
    yt-dlp
    handy
    herdr
    herdr-core
    herdr-desktop
    antigravity-cli

    # Artcraft stuff
    wordcraft
    gridcraft
    deckcraft
    photocraft
    pdfcraft
    filmcraft
    vectorcraft
  ];
}
