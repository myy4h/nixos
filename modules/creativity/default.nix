{ pkgs, pkgs-unstable, ... }:

{
  environment.systemPackages =
    with pkgs;
    [
      krita
      blender
    ]
    ++ (with pkgs-unstable; [
      aseprite
    ]);

}
