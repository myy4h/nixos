{ ... }:

{

  services.gdrive-mount.enable = true;

  imports = [
    ./gdrive.nix
  ];

}
