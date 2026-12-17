{ pkgs, pkgs-unstable, ... }:

{
  environment.systemPackages = with pkgs; [
    pkgs-unstable.vesktop
    pkgs-unstable.qbittorrent
    obsidian
    yacreader
    foliate
    onlyoffice-desktopeditors
    #spotify
    strawberry
    mpv
    nicotine-plus
    #obs-studio
    pkgs-unstable.aria2
  ];
}
