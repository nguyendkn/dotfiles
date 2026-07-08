#!/usr/bin/env bash
# macOS system preferences for dev workflow
# Run: bash scripts/macos-defaults.sh
# Many require logout/restart to take effect
set -euo pipefail

echo "Applying macOS defaults..."

# --- Finder ---
defaults write com.apple.finder ShowPathbar -bool true
defaults write com.apple.finder ShowStatusBar -bool true
defaults write com.apple.finder AppleShowAllFiles -bool true
defaults write NSGlobalDomain AppleShowAllExtensions -bool true

# --- Keyboard ---
defaults write NSGlobalDomain KeyRepeat -int 2
defaults write NSGlobalDomain InitialKeyRepeat -int 15
defaults write NSGlobalDomain NSAutomaticCapitalizationEnabled -bool false
defaults write NSGlobalDomain NSAutomaticDashSubstitutionEnabled -bool false
defaults write NSGlobalDomain NSAutomaticSpellingCorrectionEnabled -bool false

# --- Dock ---
defaults write com.apple.dock Show-recents -bool false
defaults write com.apple.dock Minimize-to-application -bool true
defaults write com.apple.dock Autohide -bool true

# --- Terminal ---
defaults write com.apple.Terminal SecureKeyboardEntry -bool true

# --- Safari ---
defaults write com.apple.Safari ShowFullURLInSmartSearchField -bool true

# --- Screen ---
defaults write com.apple.screensaver askForPassword -int 1
defaults write com.apple.screensaver askForPasswordDelay -int 0

# --- Misc ---
defaults write NSGlobalDomain NSNavPanelExpandedStateForSaveMode -bool true
defaults write NSGlobalDomain PMPrintingExpandedStateForPrint -bool true
defaults write com.apple.desktopservices DSDontWriteNetworkStores -bool true

# --- Kill affected apps ---
for app in Finder Dock Safari Terminal; do
  killall "$app" 2>/dev/null || true
done

echo "✓ macOS defaults applied. Some changes require logout/restart."
