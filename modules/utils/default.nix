{ pkgs, pkgs-unstable, ... }:

{
  environment.systemPackages =
    with pkgs;
    [
      obsidian
      yacreader
      foliate
      onlyoffice-desktopeditors
      #spotify
      strawberry
      mpv
      nicotine-plus
      mupdf
      #obs-studio
    ]
    ++ (with pkgs-unstable; [
      vesktop
      qbittorrent
      aria2
    ]);
}
