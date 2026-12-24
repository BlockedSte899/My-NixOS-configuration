{ ... }:

{
  imports = [
    ./gvfs.nix
    #./sddm.nix
    ./noctalia-greeter.nix
    ./bluetooth.nix
    ./networking.nix
    ./java.nix
    #./niri.nix
    ./shell.nix
    ./graphics.nix
    ./boot.nix
    ./secrets.nix
    ./immich.nix
    ./users.nix
    ./power.nix
    ./locale.nix
    ./steam.nix
    ./fonts.nix
    ./printing.nix
    ./obs-studio.nix
    ./ydotool.nix
    ./umbriel.nix
    ./swap.nix
  ];
}
