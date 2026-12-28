{
  pkgs,
  pkgs-unstable,
  inputs,
  ...
}:

{

  programs.direnv.enable = true;
  environment.systemPackages = with pkgs; [
    #utils
    git
    helix
    neovim
    zed-editor
    devenv
    pkgs-unstable.zellij

    cmake # need it for a nvim plug

    # lua + nix lsp
    lua-language-server
    inputs.nib.packages.${pkgs.stdenv.hostPlatform.system}.default
    nixfmt
  ];

}
