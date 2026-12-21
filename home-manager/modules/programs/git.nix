{
  home.sessionVariables = {
    GIT_CONFIG_GLOBAL = "$HOME/.config/git/config";
  };

  programs.lazygit = {
    enable = true;
    enableZshIntegration = true;
    enableFishIntegration = true;
    enableNushellIntegration = true;
  };

  programs.git = {
    enable = true;
    settings = {
      init.defaultBranch = "main";
      core.fileMode = false;
      push.autosetupremote=true;

      pull.ff = "only";

      credential.helper = "libsecret";

      safe.directory = "/etc/nixos";

      user.name = "Korimer";
      user.email = "thekclov@gmail.com";

      core.excludesFile = ''
        /.direnv
        /.venv
      '';
    };
  };
}
