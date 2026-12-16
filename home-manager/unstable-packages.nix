{ pkgs-unstable, inputs, vars, ... }:

{
  home.packages = with pkgs-unstable; [
    firefox
    yt-dlp
    herdr
    herdr-core
    herdr-desktop
    cherry-studio
    inputs.brassmc.packages.${vars.system}.default
    inputs.horizon-atlas.packages.x86_64-linux.horizon-launcher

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
