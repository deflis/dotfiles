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
      "scroll-reverser"
      "alt-tab"
      "visual-studio-code"
      "raycast"
      "espanso"
      "ghostty"
      "azookey"
      "cmux"
      # Tahoe対応がbetaなので、安定版が出るまではこちらを使用
      "jordanbaird-ice@beta"
      "xcodes-app"
      "github-copilot-for-xcode"
    ];
  };

  # Append Homebrew after Nix system paths so Nix-managed CLIs take precedence
  environment.systemPath = [
    config.homebrew.brewPrefix
    "${config.homebrew.prefix}/sbin"
  ];
}
