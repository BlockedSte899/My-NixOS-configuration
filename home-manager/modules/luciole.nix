{ inputs, pkgs, vars, ... }:

{
  imports = [ inputs.luciole.homeModules.default ];

  programs.luciole = {
    enable = true;
  };

  xdg.portal = {
    enable = true;
    extraPortals = [
      inputs.umbriel.packages.${vars.system}.xdg-desktop-portal-umbriel
      inputs.luciole.packages.${vars.system}.default
      pkgs.xdg-desktop-portal-gtk
    ];
    config.common = {
      default = [ "umbriel" "gtk" ];
      "org.freedesktop.impl.portal.FileChooser" = [ "luciole" "gtk" ];
    };
  };
}
