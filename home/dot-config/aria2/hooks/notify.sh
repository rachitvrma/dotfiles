#!/usr/bin/env bash
set -euo pipefail

file="${3:-}"
name="${file##*/}"

case "${0##*/}" in
    start)       message="Download started" ;;
    pause)       message="Download paused" ;;
    complete)    message="Download complete" ;;
    bt-complete) message="Torrent complete" ;;
    error)       message="Download failed" ;;
    *)           message="Download event" ;;
esac

notify-send --app-name=aria2 -- "$message" "${name:-Unknown file}"
