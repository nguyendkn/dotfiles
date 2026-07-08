#!/usr/bin/env bash
# bootstrap.sh — idempotent setup for macOS
# Run: ./bootstrap.sh
set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "$0")" && pwd)"
STOW_DIR="$DOTFILES_DIR/stow"

# --- Helpers ---
info()  { printf "\r[ \033[00;34m..\033[0m ] %s\n" "$1"; }
ok()    { printf "\r\033[2K[ \033[00;32mOK\033[0m ] %s\n" "$1"; }
warn()  { printf "\r[ \033[00;33m!!\033[0m ] %s\n" "$1"; }

# --- 1. Prerequisites ---
if [[ "$(uname)" != "Darwin" ]]; then
  warn "Not macOS. Some steps will be skipped."
fi

if ! xcode-select -p &>/dev/null; then
  info "Installing Xcode CLT..."
  xcode-select --install
  info "Press Enter after Xcode CLT installation completes..."
  read -r
fi

# --- 2. Homebrew ---
if ! command -v brew &>/dev/null; then
  info "Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# --- 3. Brew bundle ---
if [[ -f "$DOTFILES_DIR/Brewfile" ]]; then
  info "Running brew bundle..."
  brew bundle --file="$DOTFILES_DIR/Brewfile" --no-lock
else
  warn "No Brewfile found. Skipping brew bundle."
fi

# --- 4. Stow ---
if ! command -v stow &>/dev/null; then
  info "Installing GNU Stow..."
  brew install stow
fi

# --- 5. oh-my-zsh ---
if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
  info "Installing oh-my-zsh..."
  sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" "" --unattended
fi

# oh-my-zsh plugins + theme
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
if [[ ! -d "$ZSH_CUSTOM/themes/powerlevel10k" ]]; then
  info "Installing Powerlevel10k..."
  git clone --depth=1 https://github.com/romkatv/powerlevel10k.git "$ZSH_CUSTOM/themes/powerlevel10k"
fi
if [[ ! -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]]; then
  info "Installing zsh-autosuggestions..."
  git clone --depth=1 https://github.com/zsh-users/zsh-autosuggestions.git "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
fi
if [[ ! -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ]]; then
  info "Installing zsh-syntax-highlighting..."
  git clone --depth=1 https://github.com/zsh-users/zsh-syntax-highlighting.git "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"
fi

# --- 6. Stow packages ---
info "Stowing packages..."
cd "$STOW_DIR"
for pkg in */; do
  pkg="${pkg%/}"
  if stow -t "$HOME" --restow "$pkg" 2>/dev/null; then
    ok "Stowed: $pkg"
  else
    warn "Conflict stowing: $pkg (may need manual fix)"
  fi
done

# --- 7. Secrets ---
if [[ ! -f "$HOME/.secrets.env" ]]; then
  if [[ -f "$DOTFILES_DIR/secrets.env" ]]; then
    cp "$DOTFILES_DIR/secrets.env" "$HOME/.secrets.env"
    chmod 600 "$HOME/.secrets.env"
    ok "Copied secrets.env → ~/.secrets.env"
  else
    warn "No secrets.env found. Copy secrets.env.example → secrets.env and fill in values."
    cp "$DOTFILES_DIR/secrets.env.example" "$DOTFILES_DIR/secrets.env"
  fi
fi

# --- 8. Inject secrets into configs ---
if [[ -f "$DOTFILES_DIR/scripts/link-secrets.sh" ]]; then
  info "Injecting secrets into configs..."
  bash "$DOTFILES_DIR/scripts/link-secrets.sh"
fi

# --- 9. Default shell ---
if [[ "$SHELL" != *"zsh"* ]]; then
  info "Setting zsh as default shell..."
  chsh -s "$(which zsh)"
fi

# --- 10. macOS defaults ---
if [[ "$(uname)" == "Darwin" ]] && [[ -f "$DOTFILES_DIR/scripts/macos-defaults.sh" ]]; then
  info "Applying macOS defaults..."
  bash "$DOTFILES_DIR/scripts/macos-defaults.sh"
fi

# --- Done ---
echo ""
ok "Bootstrap complete! Next steps:"
echo "  1. Run 'p10k configure' if prompt looks wrong"
echo "  2. Run 'gh auth login' for GitHub CLI"
echo "  3. Restart terminal"
