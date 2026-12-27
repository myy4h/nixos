{ pkgs, ... }:
{
  services.xserver = {
    enable = true;
    displayManager.startx.enable = true;
    desktopManager.xfce.enable = true;
  };

  # Optional extras
  environment.systemPackages = with pkgs; [
    xfce4-whiskermenu-plugin
    xfce4-pulseaudio-plugin
    xarchiver
  ];
  programs.thunar.plugins = with pkgs; [
    thunar-volman
    thunar-archive-plugin
  ];

}
