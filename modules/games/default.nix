{
  pkgs,
  pkgs-unstable,
  ...
}:

{

  programs.steam = {
    enable = true;
    gamescopeSession.enable = true;
    extraCompatPackages = with pkgs-unstable; [
      proton-ge-bin
    ];
  };
  programs.gamemode.enable = true;

  environment.systemPackages =
    with pkgs;
    [
      mgba
      protonplus
      protontricks
    ]
    ++ (with pkgs-unstable; [
      protonup-ng
      pcsx2
      melonds
      xivlauncher
      #mangohud
      osu-lazer-bin
      lutris

      (prismlauncher.override {
        additionalLibs = with pkgs; [
          libxtst
          libxi
          libx11
          libxt
          libxext
          libxrender
        ];
      })
    ]);

  environment.sessionVariables = {
    STEAM_EXTRA_COMPAT_TOOLS_PATHS = "$HOME/.steam/root/compatibilitytools.d";
  };

}
