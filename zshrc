# ==============================================================================
# CORE MAC CLI CONFIG (Synced via ~/dotfiles)
# ==============================================================================

# --- PATH Configuration ---
# User-installed CLI binaries (e.g., claude code cli, uv, pipx, standalone tools)
export PATH="$HOME/.local/bin:$PATH"
# Enables running 'code .' from the terminal to open VS Code
export PATH="$PATH:/Applications/Visual Studio Code.app/Contents/Resources/app/bin"

# --- Tool Initializations ---
eval "$(starship init zsh)"   # Cross-shell prompt (shows Git status, language versions, etc.)
eval "$(zoxide init zsh)"     # Smart 'cd' that learns your most-used directories
source <(fzf --zsh)           # Fuzzy finder: Ctrl+R (history search), Ctrl+T (find files)

# --- Modern CLI Aliases ---
# Core Tool Replacements
alias cd="z"                      # Use zoxide automatically when typing 'cd <folder>'
alias ls="eza --icons"            # Replace 'ls' with color-coded output and file icons
alias ll="eza -lah --icons --git" # Detailed list view (all files, sizes, permissions, Git status)
alias tree="eza --tree --level=2 --icons" # Show folder structure as a 2-level tree
alias cat="bat"                   # Replace 'cat' with syntax highlighting and line numbers
alias preview="fzf --preview 'bat --color=always --style=numbers --line-range=:500 {}'" # Fuzzy find with live file preview

# Shell & Dotfiles Shortcuts
alias zshrc="code ~/.zshrc"                   # Open .zshrc in VS Code
alias brewfile="code ~/dotfiles/Brewfile"     # Edit your core Homebrew package list
alias secrets="code ~/.zshrc.local"           # Open private local secrets file (never synced to GitHub)
alias brewup="brew bundle --file=~/dotfiles/Brewfile" # Install any new packages added to your Brewfile
alias reload="source ~/.zshrc"                # Refresh terminal config immediately after saving edits
alias dotpush="git -C ~/dotfiles add . && git -C ~/dotfiles commit -m 'Update dotfiles' && git -C ~/dotfiles push" # Sync changes to GitHub

# Navigation & Safety Helpers
alias ..="cd .."                  # Jump up 1 directory
alias ...="cd ../.."              # Jump up 2 directories
alias cp="cp -i"                  # Prompt before overwriting files when copying
alias mv="mv -i"                  # Prompt before overwriting files when moving
alias rm="rm -i"                  # Prompt before deleting files
alias ip="curl -s ifconfig.me; echo" # Show your public IP address

# --- Local Secrets (Never pushed to GitHub) ---
# Put API keys, tokens, or private aliases in ~/.zshrc.local
[ -f ~/.zshrc.local ] && source ~/.zshrc.local

# --- Zsh Plugins ---
# Suggests commands in faint gray as you type based on history (Press Right Arrow to accept)
source $(brew --prefix)/share/zsh-autosuggestions/zsh-autosuggestions.zsh

# MUST be at the very end: it wraps Zsh line-editor widgets, which later plugins can overwrite.
source $(brew --prefix)/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
