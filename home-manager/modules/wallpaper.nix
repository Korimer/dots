{ self, ... }:
{
  services.wpaperd = {
    enable = true;
    settings.default = {
      duration = "10m";
      path = "${self}/resources/wallpapers/celeste";
    };
  };
}
