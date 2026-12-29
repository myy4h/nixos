{ pkgs, ... }:

{
  programs.rofi = {
    enable = true;
    theme = "Paper";
    package = pkgs.rofi;
    settings = {
      show-icons = true;
      dpi = 192;
    };
  };
}
