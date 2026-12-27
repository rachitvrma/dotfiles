#!/usr/bin/env bash
set -euo pipefail

for dir in "$HOME/.gnupg" "$HOME/.ssh"; do
    if [[ -d "$dir" ]]; then
        chmod 700 -- "$dir"
    fi
done

if [[ -f "$HOME/.ssh/config" || -L "$HOME/.ssh/config" ]]; then
    chmod 600 -- "$HOME/.ssh/config"
fi
