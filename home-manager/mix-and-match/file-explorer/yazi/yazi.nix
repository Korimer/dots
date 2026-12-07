{ pkgs, lib, config, ... }:
let
  term = lib.getExe config.mnm.packages.terminal;
  mkYaziPlugin = builtins.mapAttrs
    (name: value: {
      package = pkgs.yaziPlugins.${name};
      setup = value;
     })
    ;
in
{
  home.packages = with pkgs; [
    udisks # for mount.yazi
  ];
  programs.yazi = {
    enable = true;
    settings = {
      opener = {
        extract = [{
          run = ''7zz x %s -o*'';
          desc = "Extract here with 7zip";
        }];
        xdg-open = [{
          run = "xdg-open %s";
          orphan = true;
          desc = "Open with xdg-open";
        }];
        nvim-open = [{
          run = "${term} -e nvim %s";
          orphan = true;
          desc = "Open with nvim";
        }];
        portal-open = [{ # placeholder because apparently app pickers are too magic for suckless peeps
          run = ''${term} %s'';
          orphan = true;
          desc = "Open with gtk app picker";
        }];
      };
      open = {
        prepend_rules = [ ];
        rules = [
        {
          mime = "application/zip";
          use = [ "extract" ];
        } {
          url = "*";
          use = [ "xdg-open" "nvim-open" "portal-open" ];
        }
        ];
      };
    };

    plugins = mkYaziPlugin {
      git          = true;
      mediainfo    = true;
      zoom         = false;
      smart-enter  = false;
      smart-paste  = false;
      smart-filter = false;
      jump-to-char = false;
      ouch         = false;
      convert      = false;
      mount        = false;
      sudo         = false;
      wl-clipboard = false;
      split-tabs   = false;
      allmytoes    = true;
      office       = false;
      bypass       = false;
      compress     = false;
    };
  };
}
