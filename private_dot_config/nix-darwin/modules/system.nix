{ host, ... }:

{
  # Determinate Nix manages the Nix daemon and /etc/nix/nix.conf
  nix.enable = false;

  system = {
    stateVersion = 6;
    primaryUser = host.username;
  };

  users.users.${host.username}.home = "/Users/${host.username}";

  # Let nix-darwin manage /etc/zshenv and /etc/zshrc for Nix PATH and site-functions.
  # compinit is executed in ~/.config/zsh/sync/compilation.zsh after adding zsh-completions.
  programs.zsh = {
    enable = true;
    enableGlobalCompInit = false;
  };

  security.pam.services.sudo_local = {
    touchIdAuth = true;
    reattach = true;
  };
}
