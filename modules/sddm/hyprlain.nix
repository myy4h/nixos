{ pkgs }:

pkgs.stdenvNoCC.mkDerivation {
  pname = "hyprlain";
  version = "1.0";

  src = ./lain-theme;
  dontBuild = true;
  dontWrapQtApps = true;

  installPhase = ''
    runHook preInstall
    mkdir -p $out/share/sddm/themes/Hyprlain
    cp -r . $out/share/sddm/themes/Hyprlain/
    runHook postInstall
  '';
}
