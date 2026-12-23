{ pkgs, pkgs-unstable, ... }:

{

  imports = [
    ./wine.nix
  ];

  environment.systemPackages = with pkgs; [
    #localsend
    fastfetch
    pkgs-unstable.bat
    btop
    #smartmontools
    mame-tools
    protontricks
    #innoextract
    vkbasalt
    vulkan-tools
    ffmpeg
    fzf
    ripgrep
    tree-sitter
    tmux
    protonplus
    p7zip-rar
  ];

  environment.sessionVariables = {
    VK_ADD_LAYER_PATH = "${pkgs.vkbasalt}/share/vulkan/implicit_layer.d";
    DXVK_HUD = 0;
  };

  services.mpd.enable = false;

}
