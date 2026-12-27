#!/usr/bin/env bash
set -euo pipefail

script_dir="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
repo_root="$(cd -- "$script_dir/.." && pwd)"
dconf_file="$repo_root/.dconf/settings.ini"

if [[ ! -f "$dconf_file" ]]; then
    echo "Error: $dconf_file not found." >&2
    exit 1
fi

dconf load / < "$dconf_file"
