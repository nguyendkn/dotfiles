# ~/.zshrc — modular shell config
# Managed by GNU Stow. Edit in dotfiles/stow/zsh/.zshrc

# Powerlevel10k instant prompt (MUST be first)
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

# Load modules in order
ZSH_MODULES_DIR="$HOME/.zsh"
for module in env path plugins aliases bindings; do
  [[ -f "$ZSH_MODULES_DIR/${module}.zsh" ]] && source "$ZSH_MODULES_DIR/${module}.zsh"
done

# Secrets (gitignored, never committed)
[[ -f ~/.secrets.env ]] && source ~/.secrets.env

# Local overrides (gitignored, machine-specific)
[[ -f "$ZSH_MODULES_DIR/local.zsh" ]] && source "$ZSH_MODULES_DIR/local.zsh"

# Powerlevel10k theme (MUST be last)
[[ -f ~/.p10k.zsh ]] && source ~/.p10k.zsh
