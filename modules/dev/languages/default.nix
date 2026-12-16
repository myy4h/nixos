{ pkgs, pkgs-unstable, ... }:

{

  imports = [
    ./lsp.nix
  ];

  environment.systemPackages =
    with pkgs;
    [
      gcc
      cmake
      #jre
      nodejs
      bun
      clang-tools
      #rustup
      lua55Packages.lua
    ]
    ++ (with pkgs-unstable; [
      python3
      go
      #raylib
    ]);

}
