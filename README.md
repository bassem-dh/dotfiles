# Mac CLI Dotfiles

My minimal, fast macOS terminal setup built on **Zsh**, **Starship**, and modern Rust CLI tools—managed via Homebrew and symlinked dotfiles.

## What's Inside

* **`zshrc`** — Shell configuration, tool initializations, custom aliases, and Zsh plugins.
* **`Brewfile`** — Curated list of core Homebrew CLI tools and utilities.
* **`.gitignore`** — Ensures local secret files (`*.local`, `.env`) are never pushed to GitHub.

### Core Tools Included
* **Prompt & Shell:** `starship`, `zsh-autosuggestions`, `zsh-syntax-highlighting`
* **Navigation & Search:** `zoxide` (smart `cd`), `fzf` (fuzzy finder), `ripgrep` (`rg`), `fd`
* **Modern Coreutils:** `eza` (modern `ls`), `bat` (syntax-highlighted `cat`)
* **Version Control:** `git`, `gh` (GitHub CLI)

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

3. **Install all core packages from the `Brewfile`:**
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

*(Optional: Install a Nerd Font like `brew install --cask font-jetbrains-mono-nerd-font` and set it in your Terminal profile so file icons render properly.)*

---

## Daily Workflow & Custom Aliases

| Alias | Command | Description |
| :--- | :--- | :--- |
| `zshrc` | `open -e ~/.zshrc` | Edit shell configuration |
| `brewfile` | `open -e ~/dotfiles/Brewfile` | Edit curated core Homebrew packages |
| `secrets` | `open -e ~/.zshrc.local` | Edit private API keys/env vars (never synced) |
| `reload` | `source ~/.zshrc` | Apply config changes immediately |
| `dotpush` | `git -C ~/dotfiles add . && ...` | Commit and push dotfiles changes to GitHub |
| `preview` | `fzf --preview 'bat ...'` | Fuzzy-find files with a live syntax-highlighted preview |
| `ll` / `tree` | `eza -lah --icons --git` | Detailed file list with Git status / 2-level directory tree |

### Managing Secrets Safely
Never put API keys, tokens, or sensitive paths inside `zshrc`. Run `secrets` to open `~/.zshrc.local` and add them there:
```zsh
export MY_API_KEY="secret_value"
```
This file is automatically loaded by `zshrc` if present, and ignored by Git.
