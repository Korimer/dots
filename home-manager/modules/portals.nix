{ pkgs, lib, ... }:
{
  home.sessionVariables = {
    #GDK_DEBUG = "portals";
    #GTK_USE_PORTAL = 1;
  };

  xdg = {
    enable = true;
    portal = {
      enable = true;
      extraPortals = with pkgs; [
        xdg-desktop-portal-wlr
      ];
      config.common.default = [ "wlr" "gtk" ];
    };
    configFile."xdg-desktop-portal-wlr/config".text = lib.generators.toINI {} {
      screencast = {
        chooser_type = "simple";
        chooser_cmd = "${pkgs.wlr-utils}/bin/wlr-chooser";
      };
    };
  };
}
