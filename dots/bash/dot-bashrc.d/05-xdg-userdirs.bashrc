# vim: set ft=bash:
_ud="${XDG_CONFIG_HOME:-$HOME/.config}/user-dirs.dirs"
if [[ -r $_ud ]]; then
  set -a
  # shellcheck disable=SC1090
  . "$_ud"
  set +a
fi
unset -v _ud
