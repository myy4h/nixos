{ pkgs, pkgs-unstable, ... }:

{
  environment.systemPackages =
    with pkgs;
    [
      krita
      blender
      aseprite
    ]
    ++ (with pkgs-unstable; [
    ]);

}
