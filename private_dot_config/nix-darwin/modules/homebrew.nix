{ config, ... }:

{
  homebrew = {
    enable = true;

    onActivation = {
      autoUpdate = true;
      upgrade = true;
      cleanup = "uninstall";
    };

    # CLI tools not packaged in nixpkgs
    brews = [
      "xcodes"
    ];

    # GUI apps and 1Password CLI (kept as cask for Touch ID / app integration)
    casks = [
      "1password-cli"
      "rectangle"
      "alt-tab"
      "raycast"
      "espanso"
      "ghostty"
      "azookey"
      "xcodes-app"
      "font-hackgen"
      "font-hackgen-nerd"
      "font-hasklig"
    ];
  };

  # Append Homebrew after Nix system paths so Nix-managed CLIs take precedence
  environment.systemPath = [
    "${config.homebrew.prefix}/bin"
    "${config.homebrew.prefix}/sbin"
  ];
}
