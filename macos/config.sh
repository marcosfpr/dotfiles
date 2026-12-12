#!/usr/bin/env bash

set -Eeuo pipefail

info() {
    printf '\033[1;34m[INFO]\033[0m %s\n' "$1"
}


info "Configuring Dock and animations..."

# Disable application launch animations.
defaults write com.apple.dock launchanim -bool false

# Speed up Mission Control animations.
defaults write com.apple.dock expose-animation-duration -float 0.1

# Remove Dock auto-hide delay.
defaults write com.apple.dock autohide-delay -float 0

# Remove Dock show/hide animation.
defaults write com.apple.dock autohide-time-modifier -float 0

# Automatically hide Dock.
defaults write com.apple.dock autohide -bool true

# Disable bouncing application icons.
defaults write com.apple.dock no-bouncing -bool true

info "Configuring Spaces..."

# Prevent automatic rearrangement of workspaces.
defaults write com.apple.dock mru-spaces -bool false

info "Configuring Finder..."

# Show file extensions.
defaults write NSGlobalDomain AppleShowAllExtensions -bool true

# Show hidden files.
defaults write com.apple.finder AppleShowAllFiles -bool true

# Disable animations when opening Quick Look.
defaults write -g QLPanelAnimationDuration -float 0

info "Restarting affected services..."

killall Dock 2>/dev/null || true
killall Finder 2>/dev/null || true

printf '\033[1;32m[ OK ]\033[0m macOS defaults configured.\n'
