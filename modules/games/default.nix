{
  pkgs,
  pkgs-unstable,
  ...
}:

{
  programs.steam.enable = true;
  programs.steam.gamescopeSession.enable = true;
  programs.gamemode.enable = true;

  environment.systemPackages =
    with pkgs;
    [
      mgba
    ]
    ++ (with pkgs-unstable; [
      protonup-ng
      pcsx2
      melonds
      prismlauncher
      xivlauncher
      #mangohud
      osu-lazer-bin
      lutris
    ]);

  environment.sessionVariables = {
    STEAM_EXTRA_COMPAT_TOOLS_PATHS = "$HOME/.steam/root/compatibilitytools.d";
  };

}
