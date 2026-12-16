{
  lib,
  pkgs,
  ...
}:

let
  assoc = desktop: types: lib.genAttrs types (_: [ desktop ]);

  torrent = assoc "org.qbittorrent.qBittorrent.desktop" [
    "x-scheme-handler/magnet"
    "application/x-bittorrent"
  ];

  browser = assoc "helium.desktop" [
    "text/html"
    "x-scheme-handler/http"
    "x-scheme-handler/https"
    "x-scheme-handler/about"
    "x-scheme-handler/unknown"
  ];

  comics = assoc "yacreader.desktop" [
    "application/x-cbr"
    "application/x-cbz"
    "application/vnd.comicbook+zip"
    "application/vnd.comicbook-rar"
  ];

  media = assoc "mpv.desktop" [
    # video
    "video/mp4"
    "video/x-matroska"
    "video/webm"
    "video/x-msvideo"
    "video/quicktime"
    # audio (mimeapps.list has no wildcards, so list them out)
    "audio/flac"
    "audio/x-flac"
    "audio/mpeg"
    "audio/ogg"
    "audio/opus"
    "audio/x-wav"
    "audio/mp4"
  ];

  docs = assoc "org.kde.okular.desktop" [
    "application/pdf"
  ];
  images = assoc "org.kde.gwenview.desktop" [
    "image/png"
    "image/jpeg"
    "image/gif"
    "image/webp"
    "image/bmp"
    "image/tiff"
    "image/avif"
    "image/jxl"
    "image/svg+xml"
    "image/x-icon"
  ];

  epub = assoc "com.github.johnfactotum.Foliate.desktop" [
    "application/epub+zip"
  ];

in
{
  xdg.mimeApps = {
    enable = true;
    defaultApplications = epub // torrent // browser // comics // media // docs // images;
  };

  xdg.configFile."mimeapps.list".force = true;

  xdg.userDirs = {
  	enable = true;
	createDirectories = true;
  };
}
