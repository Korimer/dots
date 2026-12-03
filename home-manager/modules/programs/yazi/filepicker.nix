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


    configFile."xdg-desktop-portal-termfilechooser/config".text = lib.generators.toINI {} {
      filechooser = {
        cmd = "${pkgs.xdg-desktop-portal-termfilechooser}/share/xdg-desktop-portal-termfilechooser/yazi-wrapper.sh";
        default_dir = "$HOME";
        # I dont think this is necessary either
        #env = ''TERMCMD=${term} --title="filePicker" -e ${yazi}'';
      };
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

      # Is this necessary?
      ouch-extract = {
        name = "Extract with Ouch";
        exec = ''ouch d -y %f'';
        terminal = false; # Handled explicitly via alacritty -e above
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
