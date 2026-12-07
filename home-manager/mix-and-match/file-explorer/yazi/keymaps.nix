{
  programs.yazi.keymap = {
    mgr.prepend_keymap = [
      {
        on = "M";
        run = "plugin mount";
      } {
        on = "<Enter>";
        run = "plugin smart-enter";
        desc = "Enter the child directory, or open the file";
      }
    ];
  };
}
