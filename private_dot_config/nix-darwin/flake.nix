{
  description = "macOS system configuration managed by nix-darwin";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixpkgs-unstable";

    nix-darwin = {
      url = "github:nix-darwin/nix-darwin/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    { nix-darwin, nixpkgs, ... }:
    let
      host = import ./host.nix;
    in
    {
      darwinConfigurations.default = nix-darwin.lib.darwinSystem {
        specialArgs = { inherit host; };
        modules = [
          ./modules/default.nix
        ] ++ nixpkgs.lib.optional (builtins.pathExists ./local.nix) ./local.nix;
      };
    };
}
