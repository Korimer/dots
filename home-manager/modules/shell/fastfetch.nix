{ lib, config, ... }:
{
  programs.fastfetch = {
    enable = true;
  };

  programs.nushell.extraConfig = "${lib.getExe config.programs.fastfetch.package } --config examples/17.jsonc";
}
