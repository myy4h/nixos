{ pkgs, pkgs-unstable, ... }:

{

  imports = [
    ./languages
  ];
  programs.direnv.enable = true;
  environment.systemPackages = with pkgs; [
    git
    helix
    devenv
    gnumake
    zed-editor
    neovim
    pkgs-unstable.zellij
  ];

}
