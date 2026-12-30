{ config, pkgs, ... }:
{
  home.stateVersion = "27.05";

  imports = [
    ./home-manager
    ./dotfiles
  ];
}
