# AGENTS.md

## Repository Overview

This repository contains cross-platform dotfiles managed with [chezmoi](https://www.chezmoi.io/) for macOS, Linux, and Windows.

## Rules

### Require Explicit Confirmation Before Applying Changes to the Live Environment

You MUST obtain explicit user approval before running any command that applies configuration, files, or packages to the live system (outside this repository).

- **Commands requiring confirmation** include, but are not limited to:
  - `chezmoi apply`, `chezmoi update`, `chezmoi init --apply`
  - `darwin-rebuild switch`
  - Any other script or command that writes to `$HOME`, modifies system configuration, or installs/updates packages
- **Non-destructive inspection commands** (such as `chezmoi diff`, `chezmoi apply --dry-run`, and `chezmoi execute-template`) MAY be run without prior confirmation.
- **Required workflow before applying**:
  1. Run non-destructive checks (e.g., `chezmoi diff` or `--dry-run`) to inspect the exact changes and impact.
  2. Present the exact command(s) to be executed along with the diff or impact summary to the user.
  3. Wait for explicit confirmation from the user before executing the command.
- Do NOT treat a request to edit files in this repository as implicit approval to apply those changes to the live environment.
