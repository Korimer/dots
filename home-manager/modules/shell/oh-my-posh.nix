{ config, lib, ... }:
{
  programs.oh-my-posh = {
    enable = true;
    useTheme = "blue-owl";
    enableNushellIntegration = true;
  };
}
