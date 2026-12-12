#!/usr/bin/env bash

set -Eeuo pipefail

# ---------------------------------------------------------------------------
# Configuration
# ---------------------------------------------------------------------------

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
BREW_INSTALL_URL="https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh"

# ---------------------------------------------------------------------------
# Helpers
# ---------------------------------------------------------------------------

info() {
    printf '\033[1;34m[INFO]\033[0m %s\n' "$1"
}

success() {
    printf '\033[1;32m[ OK ]\033[0m %s\n' "$1"
}

error() {
    printf '\033[1;31m[ERROR]\033[0m %s\n' "$1" >&2
    exit 1
}

# ---------------------------------------------------------------------------
# Platform validation
# ---------------------------------------------------------------------------

[[ "$(uname -s)" == "Darwin" ]] || error "This script requires macOS."

# ---------------------------------------------------------------------------
# Homebrew
# ---------------------------------------------------------------------------

install_homebrew() {
    if command -v brew >/dev/null 2>&1; then
        success "Homebrew already installed."
        return
    fi

    info "Installing Homebrew..."

    /bin/bash -c "$(curl -fsSL "$BREW_INSTALL_URL")"

    success "Homebrew installed."
}

configure_homebrew() {
    local brew_path

    if [[ -x "/opt/homebrew/bin/brew" ]]; then
        brew_path="/opt/homebrew/bin/brew"
    elif [[ -x "/usr/local/bin/brew" ]]; then
        brew_path="/usr/local/bin/brew"
    else
        error "Homebrew installation not found."
    fi

    eval "$("$brew_path" shellenv)"
}

# ---------------------------------------------------------------------------
# Packages
# ---------------------------------------------------------------------------

install_packages() {
    info "Updating Homebrew..."

    brew update

    info "Installing CLI tools..."

    brew install \
        vim \
        stow

    info "Installing GUI applications..."

    brew install --cask \
        alacritty

    info "Installing SpaceJumper..."

    brew install --cask alberti42/tap/spacejumper

    success "All packages installed."
}

# ---------------------------------------------------------------------------
# Dotfiles
# ---------------------------------------------------------------------------

stow_dotfiles() {
    info "Creating dotfile symlinks..."

    cd "$REPO_ROOT"

    # Intentionally exclude latex/ and macos/.
    stow --target="$HOME" \
        editor \
        gui \
        shell

    success "Dotfiles linked."
}

# ---------------------------------------------------------------------------
# Main
# ---------------------------------------------------------------------------

main() {
    info "Starting macOS setup..."

    install_homebrew
    configure_homebrew
    install_packages
    stow_dotfiles

    success "macOS setup completed!"
}

main "$@"
