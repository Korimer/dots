{ lib, pkgs, ... }:
let
  direnv = pkgs.direnv.overrideAttrs (oldAttrs: {
    postPatch = (oldAttrs.postPatch or "") + ''
      substituteInPlace internal/cmd/env_diff.go \
        --replace-fail '"SHELL":' '"shell": true, "SHELL":'
    '';
  });
in
{
  programs = {
    direnv = {
      package = direnv;
      enable = true;
      enableFishIntegration = true;
      enableNushellIntegration = true;
      nix-direnv.enable = true;
    };
  };
}
