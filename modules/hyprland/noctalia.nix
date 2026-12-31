{ inputs, ... }:

{
  imports = [
    inputs.noctalia.nixosModules.default
    inputs.luciole.nixosModules.default
  ];

  programs = {
    noctalia.enable = true;
    luciole.enable = true;
  };

  nix.settings = {
    extra-substituters = [ "https://noctalia.cachix.org" ];
    extra-trusted-public-keys = [
      "noctalia.cachix.org-1:pCOR47nnMEo5thcxNDtzWpOxNFQsBRglJzxWPp3dkU4="
    ];
  };
}
