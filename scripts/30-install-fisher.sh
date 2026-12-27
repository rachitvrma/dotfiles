#!/usr/bin/env bash
set -euo pipefail

for cmd in fish curl; do
    if ! command -v "$cmd" >/dev/null 2>&1; then
        echo "Error: '$cmd' is required but not installed." >&2
        exit 1
    fi
done

fish -c '
    set plugins (cat $__fish_config_dir/fish_plugins)

    if functions -q fisher
        fisher update
    else
        curl -fsSL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source
        and fisher install $plugins
    end
'
