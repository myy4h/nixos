{
  description = "This Mac's Aurora NixOS configuration";

  inputs = {
    aurora.url = "github:aurora-silicon/nixos-aurora/channel-testing";
    nixpkgs.url = "nixpkgs/nixos-26.11";
    nib.url = "github:manic-systems/nib";
    nixpkgs-unstable.url = "nixpkgs/nixos-unstable";
    helium-flake = {
      url = "github:oxcl/nix-flake-helium-browser";
    };
    noctalia = {
      url = "github:noctalia-dev/noctalia/cachix";
    };
    luciole.url = "github:noctalia-dev/luciole/cachix";
    nixos-mmuvm-fex.url = "github:nrabulinski/nixos-muvm-fex";
    spicetify-nix = {
      url = "github:Gerg-L/spicetify-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
  };

  outputs =
    inputs@{
      self,
      aurora,
      nixpkgs,
      nixpkgs-unstable,
      home-manager,
      noctalia,
      luciole,
      ...
    }:
    let
      system = "aarch64-linux";
      pkgs-unstable = import nixpkgs-unstable {
        inherit system;
        config.allowUnfree = true;
      };
      auroraConfig = aurora.inputs.nixpkgs.lib.nixosSystem {
        inherit system;
        specialArgs = {
          inherit
            pkgs-unstable
            inputs
            ;
        };
        modules = [
          aurora.inputs.apple-silicon.nixosModules.default
          aurora.nixosModules.default
          aurora.nixosModules.image
          aurora.nixosModules.installed
          noctalia.nixosModules.default
          luciole.nixosModules.default
          {
            nixpkgs.overlays = [
              aurora.inputs.apple-silicon.overlays.default
              aurora.overlays.default
            ];
            nix.registry.nixpkgs.flake = aurora.inputs.nixpkgs.lib.mkDefault aurora.inputs.nixpkgs;
          }
          # Hardware and installer layout (keep this import).
          ./machine.nix
          # Put your own packages, services, and NixOS options here.
          ./owner.nix
          home-manager.nixosModules.home-manager
          {
            home-manager = {
              useGlobalPkgs = true;
              useUserPackages = true;
              users.myy4h = import ./home.nix;
              backupFileExtension = "backup";
              extraSpecialArgs = { inherit pkgs-unstable inputs; };
            };
          }
        ];
      };
    in
    {
      # The `aurora` output stays available even if you change networking.hostName.
      nixosConfigurations = {
        aurora = auroraConfig;
      }
      // {
        ${auroraConfig.config.networking.hostName} = auroraConfig;
      };
    };
}
