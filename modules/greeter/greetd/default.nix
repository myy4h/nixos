{ config, pkgs, ... }:
let
  sessions = "${config.services.displayManager.sessionData.desktops}/share";
in
{
  services.greetd = {
    enable = true;
    useTextGreeter = true;
    settings = {
      default_session = {
        user = "fayeiha";
        command =
          "${pkgs.tuigreet}/bin/tuigreet --time --remember "
          + "--sessions ${sessions}/wayland-sessions "
          + "--xsessions ${sessions}/xsessions "
          + "--cmd start-hyprland";
      };
    };
  };
}
