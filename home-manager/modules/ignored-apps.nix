{ lib, ... }:
let
  disable = name: {
    name = "${name}.desktop";
    noDisplay = lib.mkForce true;
    exec = lib.mkForce null;
  };
  ejectList = list: builtins.listToAttrs
    (map
     (name: lib.nameValuePair name (disable name))
     list
    );
in
{
  xdg.desktopEntries = ejectList [
    "helium"
  ];
}
