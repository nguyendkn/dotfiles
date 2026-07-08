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

# Claude Code (non-secret config; ANTHROPIC_AUTH_TOKEN lives in ~/.secrets.env)
# settings.json references these via ${VAR} expansion
export ANTHROPIC_BASE_URL="https://ai.boltz.one"
export ANTHROPIC_DEFAULT_OPUS_MODEL="GLM-5.2"
export ANTHROPIC_DEFAULT_SONNET_MODEL="GLM-5.2"
export ANTHROPIC_DEFAULT_HAIKU_MODEL="DeepSeek-V4-Flash"
export CLAUDE_CODE_SUBAGENT_MODEL="GLM-5.2"
export CLAUDE_CODE_AUTO_COMPACT_WINDOW="190000"
