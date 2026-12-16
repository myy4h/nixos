{ config, pkgs, ... }:

{
  home.stateVersion = "26.05";

  imports = [
    ./home-manager
    ./dotfiles
  ];

  systemd.user.sessionVariables = {
    DXVK_HUD = "0";
  };

}
