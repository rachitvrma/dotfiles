set shell := ["bash", "-euo", "pipefail", "-c"]

# Show available recipes.
default:
    @just --list

# Install every package, or only the packages supplied as arguments.
install *packages:
    "{{justfile_directory()}}/scripts/stow-install.sh" {{packages}}
    "{{justfile_directory()}}/scripts/fix-home-permissions.sh"

# Uninstall all packages (with confirmation), or selected packages.
uninstall *packages:
    "{{justfile_directory()}}/scripts/stow-uninstall.sh" {{packages}}

# Unstow selected packages, then permanently delete their source directories.
delete *packages:
    "{{justfile_directory()}}/scripts/stow-delete.sh" {{packages}}

# Preview installation without changing anything.
dry *packages:
    "{{justfile_directory()}}/scripts/stow-dry-run.sh" {{packages}}

# List available Stow packages.
packages:
    @find "{{justfile_directory()}}/dots" -mindepth 1 -maxdepth 1 -type d -printf '%f\n' | sort

# Apply secure permissions to ~/.gnupg and ~/.ssh.
permissions:
    "{{justfile_directory()}}/scripts/fix-home-permissions.sh"

# --- Arch Linux --------------------------------------------------------------

# Upgrade system and AUR packages.
update:
    paru -Syu

# Remove orphan packages and trim the package cache (keep the last 2 versions).
clean:
    paru -Yc
    sudo paccache -rk2
