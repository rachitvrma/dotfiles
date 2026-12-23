set shell := ["bash", "-euo", "pipefail", "-c"]

stow := env("STOW", "stow")
pkg  := "home"

# List available commands
default:
    @just --list

# Install (or restow) all dotfiles
install:
    ./scripts/stow-backup-conflicts.sh {{ pkg }}
    {{ stow }} -R {{ pkg }}
    @for d in ~/.gnupg ~/.ssh; do [ -d "$d" ] && chmod 700 "$d" || true; done
    @[ -f ~/.ssh/config ] && chmod 600 ~/.ssh/config || true
    @echo "=== Dotfiles Installed ==="

# Simulate stow without modifying anything
dry:
    {{ stow }} -nv {{ pkg }}

# Unstow all dotfiles
uninstall:
    {{ stow }} -D {{ pkg }}

# --- ArchLinux -----------------------------------------------------------------

# Upgrade system and AUR packages
update:
    paru -Syu

# Remove orphan packages and trim package cache (keep last 2 versions)
clean:
    paru -Yc
    sudo paccache -rk2
