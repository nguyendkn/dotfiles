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

echo "✓ Secrets injected"
