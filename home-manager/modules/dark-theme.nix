{ pkgs, ... }:

{
  #gtk = {
  #  enable = true;
  #  theme = {
  #    name = "Adwaita-dark";
  #    package = pkgs.gnome-themes-extra;
  #  };
  #  gtk3.extraConfig.gtk-application-prefer-dark-theme = true;
  #  gtk4.extraConfig.gtk-application-prefer-dark-theme = true;
  #};

  #dconf = {
  #  enable = true;
  #  settings."org/gnome/desktop/interface".color-scheme = "prefer-dark";  
  #};

  qt = {
    enable = true;
    platformTheme.name = "gtk3";
    style.name = "adwaita-dark";
    style.package = pkgs.adwaita-qt;
  };
}
