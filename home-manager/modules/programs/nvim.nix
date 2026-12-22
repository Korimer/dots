{ pkgs, ... }:
{
  programs.neovim = {
    enable = true;
    defaultEditor = true;

    sideloadInitLua = true;

    # environment
    withNodeJs = true;
    withRuby = true;
    withPython3 = true;
    
    extraPython3Packages = p: with p; [
      pynvim
      jupyter-client
      ipython
      nbformat
      jupytext
    ];

    extraPackages = with pkgs; [
      xxd
      lazygit
      tree-sitter
      gcc
      python3Packages.jupytext
    ];
  };

  programs.neovide.enable = true;
}
