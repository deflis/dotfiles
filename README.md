# dotfiles

[chezmoi](https://www.chezmoi.io/) ベースにしていちからやり直します。

![oh-my-posh](./theme.png)

<!-- `oh-my-posh config export image  --rprompt-offset 20 --author deflis` -->

## 自動インストールできないもの

- フォント
  - [Hasklig](https://github.com/i-tu/Hasklig)
  - [HackGen](https://github.com/yuru7/HackGen)
- Windows Terminal の設定

### linuxbrew でインストールした zsh を有効にする

```shell
which zsh | sudo tee -a /etc/shells
chsh -s `which zsh`
```

## なんとかしたいやつ

- [Windows Terminal のデフォルト設定を指定したい](./private_dot_config/windows_terminal/settings.json)

## macOS パッケージ管理（nix-darwin）

macOS の CLI ツール・フォント・Homebrew Cask は `nix-darwin`（Flakes）で宣言的に管理している。
設定は `~/.config/nix-darwin/` に展開され、`chezmoi apply` 時に変更を検知して `darwin-rebuild switch` が実行される。

- Nix インストーラ: [Determinate Nix](https://determinate.systems/)（`nix.enable = false` 前提）
- CLI ツール・フォント: `nixpkgs`（`private_dot_config/nix-darwin/modules/packages.nix`）
- GUI アプリ・`1password-cli`・`xcodes`: `nix-darwin` の Homebrew 連携（`private_dot_config/nix-darwin/modules/homebrew.nix`）
- 言語ランタイム・AI エージェント CLI: `mise` を維持

### 初回導入

1. Determinate Nix と Homebrew をインストールする
2. 現在の Homebrew 構成に未宣言のパッケージがないか `brew list --formula` / `brew list --cask` で確認する（`homebrew.onActivation.cleanup = "uninstall"` が有効）
3. `chezmoi apply` を実行する（`~/.config/nix-darwin/flake.lock` の生成と初回 `darwin-rebuild switch` が走る）
4. 生成された `flake.lock` をリポジトリに取り込んでバージョンを固定する:
   ```shell
   chezmoi add ~/.config/nix-darwin/flake.lock
   ```

### パッケージの更新（`flake.lock` のアップデート）

```shell
nix flake update --flake ~/.config/nix-darwin
sudo -H /run/current-system/sw/bin/darwin-rebuild switch --flake ~/.config/nix-darwin#default
chezmoi add ~/.config/nix-darwin/flake.lock
```

## パッケージのcooldown

新しく公開されたバージョンは、個人用マシンでは1日、仕事用マシンでは3日待ってから解決する。
`.chezmoi.toml.tmpl` の `isWork` で切り替え、日数は `.chezmoitemplates/release-age-days` に集約している。

| ツール | 設定 | 単位・形式 | グローバル設定の配置先 |
| --- | --- | --- | --- |
| npm / npx | `min-release-age` | 日 | `~/.npmrc` |
| pnpm | `minimumReleaseAge` | 分 | `~/.config/pnpm/config.yaml`、macOS標準の `~/Library/Preferences/pnpm/config.yaml`、Windows標準の `%LOCALAPPDATA%/pnpm/config/config.yaml` |
| Bun / bunx | `install.minimumReleaseAge` | `1d` / `3d`（Bun 1.4.4以降） | `~/.bunfig.toml` と `~/.config/.bunfig.toml` |
| Yarn（現行版） | `npmMinimalAgeGate` | `1d` / `3d` | `~/.yarnrc.yml` |
| mise | `settings.minimum_release_age` | `1d` / `3d` | `~/.config/mise/conf.d/settings.toml` |

pnpmはcooldownを `.npmrc` から設定せず、グローバルの `config.yaml` を使う。
`XDG_CONFIG_HOME` が設定されている場合、pnpmとBunはその配下を参照する。
このリポジトリのzsh設定では `~/.config` を使うため、OS標準のパスと両方に同じ内容を配置する。
独自の `XDG_CONFIG_HOME` やWindowsの独自の `LOCALAPPDATA` を使う場合は、配置先も合わせること。

miseのClaude Codeも共通のcooldownに従う。miseのnpmバックエンドは既存の組み込みaubeを使い、
cooldownはmiseから渡される。mise自体の `self-update` も共通の待機期間を継承する。

cooldownはバージョンの新規解決に対する既定値であり、プロジェクト設定やCLI引数で上書きできる。
既存のlockfileを再検査する仕組みではなく、miseの完全指定バージョンや `mise.lock` は対象外。
リリース日時を取得できないmiseバックエンドでは待機を保証できない。

設定仕様: [npm](https://docs.npmjs.com/cli/using-npm/config/#min-release-age)、
[pnpm](https://pnpm.io/configuring#global-configuration)、
[Bun](https://bun.com/docs/runtime/bunfig#installminimumreleaseage)、
[Yarn](https://yarnpkg.com/configuration/yarnrc#npmMinimalAgeGate)、
[mise](https://mise.jdx.dev/configuration/settings.html#minimum_release_age)。
