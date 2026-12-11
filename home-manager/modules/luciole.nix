{ inputs, pkgs, vars, ... }:

{
  imports = [ inputs.luciole.homeModules.default ];

  programs.luciole = {
    enable = true;
  };

  xdg.portal = {
    enable = true;
    extraPortals = [
      inputs.luciole.packages.${vars.system}.default
      pkgs.xdg-desktop-portal-gtk
    ];
    config.common = {
      default = [ "gtk" ];
      "org.freedesktop.impl.portal.FileChooser" = [ "luciole" "gtk" ];
    };
  };
}
