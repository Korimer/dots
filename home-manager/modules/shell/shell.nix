{ pkgs, ... }:
{
  programs.fish = {
    enable = true;
    interactiveShellInit = ''
      set -g fish_greeting
    '';
  };
  programs.nushell = {
    enable = true;
    loadSessionVariables = true;
    plugins = with pkgs.nushellPlugins; [
      gstat
    ];
    settings = {
      show_banner = "short";
      completions = {
        algorithm = "fuzzy";
        sort = "smart"; # sorts by match score when using fuzzy matching
        case_sensitive = false;
        quick = true;
        partial = true;
      };
    };
  };
}
