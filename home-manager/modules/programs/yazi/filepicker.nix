{ config, lib, pkgs, ... }:
let
  term = lib.getExe config.mnm.packages.terminal;
  yazi = lib.getExe config.programs.yazi.package;
in
{
  xdg = {
    portal = {
      extraPortals = with pkgs; [
        xdg-desktop-portal-termfilechooser
      ];
    config.common."org.freedesktop.impl.portal.FileChooser" = [ "termfilechooser" ];
    };

    mimeApps.defaultApplications = {
      "inode/directory" = ["yazi.desktop"];
      "application/zip" = ["yazi-archive.desktop"];
    };

    desktopEntries = {
      yazi = {
        name = "Yazi";
        exec = ''${term} --title="filePicker" -e ${yazi} %u'';
        terminal = false;
        mimeType = [ "inode/directory" ];
      };
      yazi-archive = {
        name = "Yazi";
        exec = "${term} -e ${yazi} %f";
        terminal = false;
        mimeType = [ 
          "application/zip"
          "application/x-tar"
          "application/gzip"
          "application/x-bzip2"
          "application/x-xz"
          "application/zstd"
          "application/x-7z-compressed"
          "application/vnd.rar"
        ];
      };
    };
  };
}
