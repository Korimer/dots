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

  mnm.definitions.localscreenshot = mkShot "region" ''
    region=$(still -c slurp)
    grim -g "$region" "$file"
  '';

  mnm.definitions.globalscreenshot = mkShot "screen" ''
    output=$(still -c "slurp -o -f '%o'")
    grim -o "$output" "$file"
  '';

  mnm.definitions.fullscreenshot = mkShot "full" ''
    grim "$file"
  '';

}
