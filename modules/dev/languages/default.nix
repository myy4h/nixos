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
      nodejs
      bun
      clang-tools
      #rustup
      lua55Packages.lua
      python3
    ]
    ++ (with pkgs-unstable; [
      go
      #raylib
    ]);

}
