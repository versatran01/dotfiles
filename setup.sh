#!/bin/sh
set -eu

for tool in brew chezmoi; do
    if ! command -v "$tool" >/dev/null 2>&1; then
        printf 'Install %s before running this script.\n' "$tool" >&2
        exit 1
    fi
done

chezmoi apply
brew bundle install --no-upgrade --file="$HOME/.config/brewfile/Brewfile"

printf 'Setup complete. Open a fresh Zsh session to load the plugins.\n'
