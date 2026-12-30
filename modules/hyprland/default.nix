{pkgs, ... }:
{
    nix.settings = {
        extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
    };

    programs.hyprland = {
        enable = true;
        xwayland.enable = true;
    };

    programs.niri.enable = true;

    programs.luciole.enable = true;

  services.gvfs.enable = true;
   
    programs.noctalia = {
        enable = true;
        recommendedServices.enable = true;
    };

    environment.systemPackages = with pkgs; [
    kitty # or ghostty / foot / alacritty
    wl-clipboard
    grim
    slurp
    brightnessctl
    playerctl
        xwayland-satellite
  ];


}
