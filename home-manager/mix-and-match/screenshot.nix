{ config, lib, pkgs, ... }:
let
  screenshotDir = "${config.home.homeDirectory}/Pictures/Screenshots";

  mkShot = name: capture: lib.getExe (pkgs.writeShellApplication {
    name = "screenshot-${name}";
    runtimeInputs = with pkgs; [ grim slurp wl-clipboard libnotify coreutils still ];
    text = ''
      dir=${lib.escapeShellArg screenshotDir}
      mkdir -p "$dir"
      file="$dir/$(date +%Y-%m-%d_%H-%M-%S).png"

      ${capture}

      wl-copy < "$file"
      notify-send -i "$file" "Screenshot saved" "$file"
    '';
  });
in
{
  home.packages = with pkgs; [ grim slurp wl-clipboard ];

  systemd.user.tmpfiles.rules = [
    "d ${screenshotDir} 0700 - - m:7d"
  ];

  # Shellcheck SC2016 says $() doesnt expand in single quotes.
  # This is intended - slurp should run inside of still
  mnm.definitions.localscreenshot = mkShot "region" ''
    export file
    # shellcheck disable=SC2016
    still -c 'grim -g "$(slurp)" "$file"'
  '';

  mnm.definitions.globalscreenshot = mkShot "screen" ''
    export file
    # shellcheck disable=SC2016
    still -c 'grim -o "$(slurp -o -f %o)" "$file"'
  '';

  mnm.definitions.fullscreenshot = mkShot "full" ''
    grim "$file"
  '';

}
