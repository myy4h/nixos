{ pkgs, pkgs-unstable, ... }:

{

  imports = [
    ./noctalia.nix
  ];

  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };

  environment.systemPackages = with pkgs; [
    hyprland
    hyprpaper
    hyprshot
    xdg-desktop-portal-hyprland
    quickshell
    qt6.qtdeclarative
    swaynotificationcenter
    pkgs-unstable.satty
    wl-clipboard
    wf-recorder
    wl-clip-persist
    hyprpolkitagent
  ];

  environment.sessionVariables = {
    QMLLS_BUILD_DIRS = "${pkgs.qt6.qtdeclarative}/lib/qt-6/qml/:${pkgs.quickshell}/lib/qt-6/qml/";
    QML_IMPORT_PATH = "$PWD/src";
  };
}
