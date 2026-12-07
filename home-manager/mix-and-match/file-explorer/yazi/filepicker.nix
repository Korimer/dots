{ config, lib, pkgs, ... }:
let
  term = lib.getExe config.mnm.packages.terminal;
  yazi = lib.getExe config.programs.yazi.package;
  yaziCmd = ''${term} --title="filePicker" -e ${yazi} %u'';
in
{
  mnm.definitions.file-explorer = pkgs.writeShellScriptBin "yazi-term" yaziCmd;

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
        exec = yaziCmd;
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
