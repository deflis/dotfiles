{ host, ... }:

{
  imports = [
    ./system.nix
    ./packages.nix
    ./homebrew.nix
  ];

  nixpkgs = {
    hostPlatform = host.system;
    config.allowUnfree = true;
  };
}
