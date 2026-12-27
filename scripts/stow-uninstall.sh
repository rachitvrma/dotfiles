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

uninstall_all=0
if (($# == 0)); then
    mapfile -t packages < <(list_packages)
    uninstall_all=1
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

if ((uninstall_all)); then
    printf 'This will uninstall ALL %d Stow packages:\n' "${#packages[@]}"
    printf '  %s\n' "${packages[@]}"
    read -r -p 'Continue? [y/N] ' answer || answer=''
    case "${answer,,}" in
        y|yes) ;;
        *) echo 'Aborted.'; exit 1 ;;
    esac
fi

"$stow_cmd" -D "${packages[@]}"
printf 'Uninstalled %d package(s): %s\n' "${#packages[@]}" "${packages[*]}"
