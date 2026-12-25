# dotfiles

![oh-my-posh](./theme.png)

<!-- `oh-my-posh config export image  --rprompt-offset 20 --author deflis` -->

## 導入手順

### macOS

1. 前提ツールをインストールする
   - [Determinate Nix](https://determinate.systems/)
   - [Homebrew](https://brew.sh/)
     ```shell
     /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
     ```
2. dotfiles を適用する
   ```shell
   sh -c "$(curl -fsLS chezmoi.io/get)" -- init --apply deflis
   ```
3. 初回の `darwin-rebuild` で `/etc/zshrc` などの退避を求められた場合は、指定されたファイルをリネームして `chezmoi apply` を再実行する
   ```shell
   sudo mv /etc/zshrc /etc/zshrc.before-nix-darwin
   sudo mv /etc/zprofile /etc/zprofile.before-nix-darwin
   chezmoi apply
   ```

### Linux

1. dotfiles を適用する
   ```shell
   sh -c "$(curl -fsLS chezmoi.io/get)" -- init --apply deflis
   ```
2. linuxbrew でインストールした zsh を有効にする
   ```shell
   which zsh | sudo tee -a /etc/shells
   chsh -s "$(which zsh)"
   ```

### Windows

1. PowerShell 7 と chezmoi をインストールする
   ```powershell
   winget install Microsoft.PowerShell
   winget install twpayne.chezmoi
   ```
2. PowerShell 7 を起動し、dotfiles を適用する
   ```powershell
   chezmoi init --apply deflis
   ```

## 手動で設定するもの

- フォント（Linux / Windows）
  - [Hasklig](https://github.com/i-tu/Hasklig)
  - [HackGen](https://github.com/yuru7/HackGen)
- Windows Terminal の設定（[`settings.json`](./private_dot_config/windows_terminal/settings.json)）
- 1Password の SSH Agent / CLI 生体認証連携（利用する場合）
