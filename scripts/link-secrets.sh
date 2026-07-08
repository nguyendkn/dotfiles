#!/usr/bin/env bash
# Inject secrets into config files that need them
# NOTE: Writes directly to target files (not through symlinks) to avoid
# overwriting stow source files
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
DOTFILES_DIR="$(dirname "$SCRIPT_DIR")"
SECRETS_FILE="$HOME/.secrets.env"

if [[ ! -f "$SECRETS_FILE" ]]; then
  echo "ERROR: $SECRETS_FILE not found. Copy secrets.env.example → secrets.env and fill in values."
  exit 1
fi

source "$SECRETS_FILE"

# npmrc — replace placeholder with actual token
# Write to a temp file then copy to target (avoids overwriting symlink source)
if [[ -n "${NPM_TOKEN:-}" ]]; then
  NPMRC_SRC="$DOTFILES_DIR/stow/npm/.npmrc"
  if [[ -f "$NPMRC_SRC" ]]; then
    TMPFILE=$(mktemp)
    sed "s/\${NPM_TOKEN}/$NPM_TOKEN/g" "$NPMRC_SRC" > "$TMPFILE"
    # Remove symlink, write regular file with real token
    rm -f "$HOME/.npmrc"
    cp "$TMPFILE" "$HOME/.npmrc"
    chmod 600 "$HOME/.npmrc"
    rm -f "$TMPFILE"
    echo "✓ .npmrc updated with NPM_TOKEN"
  fi
fi

# Claude Code settings.json — inject all env vars via jq
# Template (stow/claude/.claude/settings.json) holds ${VAR} placeholders.
# We remove the stow symlink, then write a regular file with real values.
CLAUDE_SETTINGS="$HOME/.claude/settings.json"
CLAUDE_SRC="$DOTFILES_DIR/stow/claude/.claude/settings.json"
if [[ -f "$CLAUDE_SRC" ]]; then
  # Remove symlink (or stale file) so we write a regular file
  rm -f "$CLAUDE_SETTINGS"
  # Inject all env vars into the template
  jq -n \
    --arg auth_token "${ANTHROPIC_AUTH_TOKEN:-}" \
    --arg base_url "${ANTHROPIC_BASE_URL:-}" \
    --arg opus_model "${ANTHROPIC_DEFAULT_OPUS_MODEL:-}" \
    --arg sonnet_model "${ANTHROPIC_DEFAULT_SONNET_MODEL:-}" \
    --arg haiku_model "${ANTHROPIC_DEFAULT_HAIKU_MODEL:-}" \
    --arg subagent_model "${CLAUDE_CODE_SUBAGENT_MODEL:-}" \
    --arg compact_window "${CLAUDE_CODE_AUTO_COMPACT_WINDOW:-}" \
    '
      $template | .env.ANTHROPIC_AUTH_TOKEN = $auth_token
                | .env.ANTHROPIC_BASE_URL = $base_url
                | .env.ANTHROPIC_DEFAULT_OPUS_MODEL = $opus_model
                | .env.ANTHROPIC_DEFAULT_SONNET_MODEL = $sonnet_model
                | .env.ANTHROPIC_DEFAULT_HAIKU_MODEL = $haiku_model
                | .env.CLAUDE_CODE_SUBAGENT_MODEL = $subagent_model
                | .env.CLAUDE_CODE_AUTO_COMPACT_WINDOW = $compact_window
    ' --argjson template "$(cat "$CLAUDE_SRC")" > "$CLAUDE_SETTINGS"
  chmod 600 "$CLAUDE_SETTINGS"
  echo "✓ .claude/settings.json updated with env vars"
fi

echo "✓ Secrets injected"
