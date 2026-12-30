{
  config,
  pkgs,
  inputs,
  ...
}:

let
  pkgs-x86 = import pkgs.path {
    system = "x86_64-linux";
    config.allowUnfree = true;
  };
in
{
  boot.binfmt.emulatedSystems = [ "x86_64-linux" ];

  environment.systemPackages = [
    pkgs-x86.wineWow64Packages.waylandFull
    pkgs.muvm
    pkgs.fex
    pkgs.squashfuse
    pkgs.box64
    pkgs-x86.winetricks
  ];
}
