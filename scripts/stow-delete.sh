#!/usr/bin/env bash
# Unstow selected packages and permanently remove their source directories.
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
repo_root="$(cd -- "$script_dir/.." && pwd)"
stow_dir="$repo_root/dots"
stow_cmd="${STOW:-stow}"

if (($# == 0)); then
    printf 'Usage: just delete <package...>\n' >&2
    printf 'This command requires one or more package names; it never deletes all packages.\n' >&2
    exit 2
fi

packages=("$@")
declare -A seen=()

for package in "${packages[@]}"; do
    if [[ ! "$package" =~ ^[a-z0-9][a-z0-9.-]*$ ]]; then
        printf 'Invalid package name: %s\n' "$package" >&2
        exit 2
    fi

    if [[ -n "${seen[$package]+x}" ]]; then
        printf 'Package specified more than once: %s\n' "$package" >&2
        exit 2
    fi
    seen["$package"]=1

    if [[ ! -d "$stow_dir/$package" || -L "$stow_dir/$package" ]]; then
        printf 'Unknown or unsafe Stow package: %s\n' "$package" >&2
        printf 'Available packages:\n' >&2
        find "$stow_dir" -mindepth 1 -maxdepth 1 -type d -printf '%f\n' | sort >&2
        exit 2
    fi
done

printf 'This operation will:\n'
printf '  1. Unstow the following package(s):\n'
printf '     %s\n' "${packages[@]}"
printf '  2. Permanently delete their source directories from:\n'
printf '     %s\n' "$stow_dir"
printf '\nThis cannot be undone by GNU Stow.\n'

if [[ ! -t 0 ]]; then
    echo 'Refusing to continue without an interactive confirmation.' >&2
    exit 1
fi

read -r -p "Type 'delete' to continue: " answer
if [[ "$answer" != 'delete' ]]; then
    echo 'Aborted.'
    exit 1
fi

cd "$repo_root"
"$stow_cmd" -D "${packages[@]}"

for package in "${packages[@]}"; do
    printf 'Deleting source package: %s\n' "$package"
    rm -rf -- "$stow_dir/$package"
done

printf 'Deleted %d package(s): %s\n' "${#packages[@]}" "${packages[*]}"
