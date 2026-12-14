{ lib, pkgs, ... }:
let term = lib.getExe pkgs.kitty; in
{
  home.packages = with pkgs; [ kitty tofi ];
  mnm.definitions.terminal = term;
  mnm.definitions.quickterminal = pkgs.writeShellScriptBin "quick-terminal" ''
    cmd=$(bash -c "compgen -c" | sort -u | tofi --prompt-text "Command: " --require-match=false) || exit 0
    [ -n "$cmd" ] || exit 0
    ${term} --hold sh -c "$cmd"
  '';
}
