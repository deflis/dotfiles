{
  host,
  lib,
  pkgs,
  ...
}:

{
  environment.systemPackages =
    with pkgs;
    [
      atuin
      awscli2
      carapace
      chezmoi
      fzf
      gh
      ghq
      git
      git-wt
      jq
      jujutsu
      mise
      oh-my-posh
      ripgrep
      tree
      zoxide
      zsh
    ]
    ++ lib.optionals host.isWork [
      ssm-session-manager-plugin
    ];

  fonts.packages = with pkgs; [
    hackgen-font
    hackgen-nf-font
    hasklig
  ];
}
