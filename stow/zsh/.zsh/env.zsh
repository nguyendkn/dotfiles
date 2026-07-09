# Environment variables
# Secrets loaded from ~/.secrets.env (gitignored)

# ulimit
ulimit -n 65536

# Cargo
. "$HOME/.cargo/env"

# opencode
export PATH="$HOME/.opencode/bin:$PATH"

# codebase-memory-mcp
export PATH="$HOME/.local/bin:$PATH"

# Grok
export PATH="$HOME/.grok/bin:$PATH"
fpath=(~/.grok/completions/zsh $fpath)
autoload -Uz compinit && compinit -C

# Bun
if [[ -d "$HOME/.bun/bin" ]] && [[ ":$PATH:" != *":$HOME/.bun/bin:"* ]]; then
  export PATH="$HOME/.bun/bin:$PATH"
fi

