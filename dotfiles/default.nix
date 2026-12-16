{ config, ... }:

let
  dotfiles = "/etc/nixos/dotfiles/config";
  create_symlink = path: config.lib.file.mkOutOfStoreSymlink path;
  configs = {
    nvim = "nvim";
    tmux = "tmux";
    mpv = "mpv";
    hypr = "hypr";
    kitty = "kitty";
    quickshell = "quickshell";
    alacritty = "alacritty";
    helix = "helix";
    yazi = "yazi";
  };
in
{
  # Iterate over xdg configs and map them accordingly
  xdg.configFile = builtins.mapAttrs (name: subpath: {
    source = create_symlink "${dotfiles}/${subpath}";
    recursive = true;
  }) configs;

}
