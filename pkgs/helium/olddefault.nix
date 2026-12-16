{
  lib,
  stdenv,
  fetchurl,
  appimageTools,
}:
let
  pname = "helium";
  version = "0.18.1.1";
  src = fetchurl {
    url = "https://github.com/imputnet/helium-linux/releases/download/${version}/helium-${version}-x86_64.AppImage";
    hash = "sha256-0eG5k9+/7gbp+Q6KKc1Y6HpHUZewT8BIdQYifDOFacs=";
  };
  #src = /home/fayeiha/Documents/helium-0.14.5.1-x86_64.AppImage;
  appimageContents = appimageTools.extractType2 { inherit pname version src; };
  icon = ./icon.png;
in
appimageTools.wrapType2 {
  inherit pname version src;
  extraInstallCommands = ''
    install -m 444 -D ${appimageContents}/helium.desktop -t $out/share/applications
    install -m 444 -D ${icon} $out/share/icons/hicolor/512x512/apps/${pname}.png
    substituteInPlace $out/share/applications/helium.desktop \
        --replace-fail 'Icon=helium' 'Icon=${pname}'
  '';
}
