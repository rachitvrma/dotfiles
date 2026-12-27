#!/usr/bin/env bash
# Back up pre-existing target files that would conflict with selected Stow packages.
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
repo_root="$(cd -- "$script_dir/.." && pwd)"
stow_dir="$repo_root/dots"
cd "$repo_root"

list_packages() {
    find "$stow_dir" -mindepth 1 -maxdepth 1 -type d -printf '%f\n' | sort
}

if (($# == 0)); then
    mapfile -t packages < <(list_packages)
else
    packages=("$@")
fi

to_target() {
    local rel="$1" part out=""
    local -a parts
    IFS='/' read -r -a parts <<< "$rel"
    for part in "${parts[@]}"; do
        if [[ "$part" == dot-* ]]; then
            part=".${part#dot-}"
        fi
        out+="/$part"
    done
    printf '%s\n' "$HOME$out"
}

for package in "${packages[@]}"; do
    pkg_dir="$stow_dir/$package"
    if [[ ! -d "$pkg_dir" ]]; then
        printf 'Unknown Stow package: %s\n' "$package" >&2
        exit 2
    fi

    while IFS= read -r -d '' src; do
        rel="${src#"$pkg_dir"/}"
        target="$(to_target "$rel")"
        if [[ -e "$target" || -L "$target" ]]; then
            src_real="$(readlink -m -- "$src")"
            target_real="$(readlink -m -- "$target")"
            if [[ "$target_real" != "$src_real" ]]; then
                backup="$target.pre-stow"
                n=1
                while [[ -e "$backup" || -L "$backup" ]]; do
                    backup="$target.pre-stow.$n"
                    ((n += 1))
                done
                printf 'Backing up conflict: %s -> %s\n' "$target" "$backup"
                mv -- "$target" "$backup"
            fi
        fi
    done < <(find "$pkg_dir" -mindepth 1 \( -type f -o -type l \) -print0)
done
