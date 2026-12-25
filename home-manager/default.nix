{ ... }:

{
  imports = [
    ./mimeapps.nix
    ./zsh
    ./git.nix
    ./spicetify.nix
    ./cursor
    ./rofi.nix
  ];

  xdg.desktopEntries.pcsx2-vkbasalt = {
    name = "PCSX2 (vkBasalt)";
    comment = "PCSX2 with vkBasalt enabled";
    exec = "env ENABLE_VKBASALT=1 pcsx2-qt";
    icon = "PCSX2";
    categories = [
      "Game"
      "Emulator"
    ];
    terminal = false;
  };
}
