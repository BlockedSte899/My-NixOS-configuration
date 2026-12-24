{ pkgs, ... }:

{
  home.packages = with pkgs; [
    smartmontools

    ffmpeg
    xarchiver
    fzf
    mpv
    mpc
    gowall

    gimp
    blockbench
    lmstudio
    codex
    onlyoffice-desktopeditors
    bottles
    obsidian
    localsend
    qbittorrent
    ferdium
    (pkgs.callPackage ./packages/viber.nix { })
    teams-for-linux
    google-chrome
    kdePackages.okular
    kdePackages.kate
    ayugram-desktop
    gparted
    mindustry
  ];
}

