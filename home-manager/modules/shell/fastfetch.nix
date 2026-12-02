{ lib, config, ... }:
{
  programs.fastfetch = {
    enable = true;
  };

  xdg.configFile."fastfetch/config.jsonc".source = "${config.programs.fastfetch.package}/share/fastfetch/presets/25.jsonc";

  programs.nushell.extraConfig = "${lib.getExe config.programs.fastfetch.package }";
}
