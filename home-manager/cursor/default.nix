{ pkgs, ... }:
{
  home.pointerCursor = {
    enable = true;
    name = "miku-cursor-linux";
    size = 24;
    package = pkgs.runCommand "miku-cursor" { } ''
      mkdir -p $out/share/icons
      cp -r ${./miku-cursor-linux} $out/share/icons/miku-cursor-linux
    '';
    gtk.enable = true;
    x11.enable = true;
  };

  gtk.enable = true;
}
