{ pkgs, ... }:
{
  home.packages = with pkgs; [
    perlPackages.Apppapersway # window manager daemon
    sov # sway overview
  ];
}
