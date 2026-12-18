{ pkgs, ... }:
let
  westonIni = pkgs.writeText "weston.ini" ''
    [keyboard]
    keymap_layout=fr

    [output]
    name=HDMI-A-2
    mode=1920x1080

    [output]
    name=HDMI-A-1
    mode=off

    [shell]
    cursor-theme=Adwaita
    cursor-size=24
  '';
  hyprlain = pkgs.callPackage ./hyprlain.nix { };
in
{

  environment.systemPackages = [
    hyprlain
    pkgs.adwaita-icon-theme
  ];

  services.displayManager = {
    sddm = {
      enable = true;
      package = pkgs.kdePackages.sddm;
      wayland.enable = true;
      settings = {
        Wayland.CompositorCommand = "${pkgs.weston}/bin/weston --shell=kiosk -c ${westonIni}";
        Theme = {
          CursorTheme = "Adwaita";
          CursorSize = 24;
        };
      };
      theme = "Hyprlain";
      extraPackages =
        with pkgs.kdePackages;
        [
          qtmultimedia
          qtsvg
          qtwayland
          qtvirtualkeyboard
          qt5compat
        ]
        ++ (with pkgs; [
        ]);
    };
    defaultSession = "hyprland";
  };
}
