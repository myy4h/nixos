{ pkgs, pkgs-unstable, ... }:

{

  environment.systemPackages = with pkgs; [
    pkgs-unstable.nixd
    nixfmt
    nil
    lua-language-server
    gopls
  ];

}
