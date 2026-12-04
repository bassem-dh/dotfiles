# Mac CLI Dotfiles

My minimal, fast macOS terminal setup built on **Zsh**, **Starship**, and modern Rust CLI tools—managed via Homebrew and symlinked dotfiles.

## What's Inside

* **`zshrc`** — Shell configuration, VS Code `PATH`, tool initializations, custom aliases, and Zsh plugins.
* **`Brewfile`** — Curated list of core Homebrew CLI tools, GUI apps (casks), and Nerd Fonts.
* **`.gitignore`** — Ensures local secret files (`*.local`, `.env`) are never pushed to GitHub.

### Core Tools & Apps Included
* **Prompt & Shell:** `starship`, `zsh-autosuggestions`, `zsh-syntax-highlighting`
* **Navigation & Search:** `zoxide` (smart `cd`), `fzf` (fuzzy finder), `ripgrep` (`rg`), `fd`
* **Modern Coreutils:** `eza` (modern `ls`), `bat` (syntax-highlighted `cat`)
* **Version Control:** `git`, `gh` (GitHub CLI)
* **Apps & Fonts (Casks):** `visual-studio-code` (`code .`), `font-jetbrains-mono-nerd-font`

---

## Fresh Mac Setup (Restore Guide)

To replicate this exact setup on a new Mac:

1. **Install Homebrew** (if not already installed):
   ```bash
   /bin/bash -c "\$(curl -fsSL https://githubusercontent.com)"
   ```

2. **Clone this repository:**
   ```bash
   git clone https://github.com ~/dotfiles
   ```

3. **Install all core tools, apps, and fonts from the `Brewfile`:**
   ```bash
   brew bundle --file=~/dotfiles/Brewfile
   ```

4. **Symlink `zshrc` and create a local secrets file:**
   ```bash
   mv ~/.zshrc ~/.zshrc.backup 2>/dev/null || true
   ln -s ~/dotfiles/zshrc ~/.zshrc
   touch ~/.zshrc.local
   ```

5. **Reload your shell:**
   ```bash
   source ~/.zshrc
   ```

6. **Enable Nerd Font Icons:**
   * **macOS Terminal:** Press `Cmd + ,` → **Profiles** → **Text** → set Font to **JetBrainsMono Nerd Font**.
   * **VS Code:** Press `Cmd + ,` → search `Terminal › Integrated: Font Family` → set to `JetBrainsMono Nerd Font`.

---

## Daily Workflow & Custom Aliases

| Alias | Command | Description |
| :--- | :--- | :--- |
| `zshrc` | `code ~/.zshrc` | Edit shell configuration in VS Code |
| `brewfile` | `code ~/dotfiles/Brewfile` | Edit curated core Homebrew packages |
| `secrets` | `code ~/.zshrc.local` | Edit private API keys/env vars (never synced) |
| `brewup` | `brew bundle --file=~/dotfiles/Brewfile` | Install any newly added packages from your `Brewfile` |
| `reload` | `source ~/.zshrc` | Apply config changes immediately |
| `dotpush` | `git -C ~/dotfiles add . && ...` | Commit and push dotfiles changes to GitHub |
| `preview` | `fzf --preview 'bat ...'` | Fuzzy-find files with a live syntax-highlighted preview |
| `ll` / `tree` | `eza -lah --icons --git` | Detailed file list with Git status / 2-level directory tree |

### Adding New Core Tools Later
1. Test the tool locally with `brew install <tool>`.
2. If you want to keep it, run `brewfile` and add `brew "<tool>"` (or `cask "<app>"`).
3. Run `brewup` to ensure it's synced locally, then `dotpush` to back it up to GitHub.

### Managing Secrets Safely
Never put API keys, tokens, or sensitive paths inside `zshrc`. Run `secrets` to open `~/.zshrc.local` in VS Code and add them there:
```zsh
export MY_API_KEY="secret_value"
```
This file is automatically loaded by `zshrc` if present, and ignored by Git.
