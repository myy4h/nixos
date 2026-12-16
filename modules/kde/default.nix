{ pkgs, ... }:

{

  environment.systemPackages = with pkgs.kdePackages; [
    okular
    kate
    gwenview
    ark
  ];

}
