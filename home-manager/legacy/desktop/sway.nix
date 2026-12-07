{ pkgs, ... }:
{
  programs.i3status = {
    enable = true;
    general = {
      output_format = "i3bar";
    };
  };
  home.packages = with pkgs; [
    perlPackages.Apppapersway # window manager daemon
    sov # sway overview
  ];
}
