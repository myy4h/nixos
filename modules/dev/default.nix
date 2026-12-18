{ pkgs, pkgs-unstable, ... }:

{

  imports = [
    ./editor
    ./languages
  ];
  programs.direnv.enable = true;
  environment.systemPackages = with pkgs; [
    git
    #helix
    pkgs-unstable.devenv
    gnumake
  ];

}
