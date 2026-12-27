{ pkgs, pkgs-unstable, ... }:

{

  imports = [
    ./wine.nix
  ];

  environment.systemPackages =
    with pkgs;
    [
      #localsend
      fastfetch
      btop
      #smartmontools
      mame-tools
      #innoextract
      vkbasalt
      vulkan-tools
      ffmpeg
      fzf
      ripgrep
      tree-sitter
      tmux
      p7zip-rar
    ]
    ++ (with pkgs-unstable; [
      bat
    ]);

  environment.sessionVariables = {
    VK_ADD_LAYER_PATH = "${pkgs.vkbasalt}/share/vulkan/implicit_layer.d";
    DXVK_HUD = 0;
  };

  services.mpd.enable = false;

}
