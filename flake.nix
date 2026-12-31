{
  description = "base conf flake";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "nixpkgs/nixos-unstable";
    luciole.url = "github:noctalia-dev/luciole/cachix";
    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    noctalia.url = "github:noctalia-dev/noctalia/cachix";
    helium-flake = {
      url = "github:myy4h/nix-flake-helium-browser";
    };
    nib.url = "github:manic-systems/nib";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      nixpkgs-unstable,
      home-manager,
      ...
    }:
    let
      system = "x86_64-linux";
      pkgs-unstable = import nixpkgs-unstable {
        inherit system;
        config.allowUnfree = true;
      };
    in
    {
      nixosConfigurations.fayeiha = nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = {
          inherit
            pkgs-unstable
            inputs
            ;
        };
        modules = [
          ./configuration.nix
          home-manager.nixosModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              users.fayeiha = import ./home.nix;
              backupFileExtension = "backup";
              extraSpecialArgs = { inherit pkgs-unstable inputs; };
            };
          }
        ];
      };
    };
}
