{ pkgs, pkgs-unstable, ... }:

{

  imports = [
    ./languages
  ];
  programs.direnv.enable = true;
  environment.systemPackages = with pkgs; [
    git
    helix
    pkgs-unstable.devenv
    gnumake
    zed-editor
    neovim
    pkgs-unstable.zellij
  ];

}
