#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
repo_root="$(cd -- "$script_dir/.." && pwd)"
stow_dir="$repo_root/dots"
stow_cmd="${STOW:-stow}"
cd "$repo_root"

list_packages() {
    find "$stow_dir" -mindepth 1 -maxdepth 1 -type d -printf '%f\n' | sort
}

if (($# == 0)); then
    mapfile -t packages < <(list_packages)
else
    packages=("$@")
fi

if ((${#packages[@]} == 0)); then
    echo "No Stow packages found in $stow_dir" >&2
    exit 1
fi

for package in "${packages[@]}"; do
    if [[ ! "$package" =~ ^[a-z0-9][a-z0-9.-]*$ ]]; then
        printf 'Invalid package name: %s\n' "$package" >&2
        exit 2
    fi
    if [[ ! -d "$stow_dir/$package" ]]; then
        printf 'Unknown Stow package: %s\n' "$package" >&2
        printf 'Available packages:\n' >&2
        list_packages >&2
        exit 2
    fi
done

"$script_dir/stow-backup-conflicts.sh" "${packages[@]}"
"$stow_cmd" -R "${packages[@]}"
printf 'Installed %d package(s): %s\n' "${#packages[@]}" "${packages[*]}"
