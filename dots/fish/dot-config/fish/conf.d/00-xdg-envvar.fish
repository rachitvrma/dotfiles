test -n "$XDG_CONFIG_HOME"; or set -gx XDG_CONFIG_HOME $HOME/.config
test -n "$XDG_CACHE_HOME"; or set -gx XDG_CACHE_HOME $HOME/.cache
test -n "$XDG_DATA_HOME"; or set -gx XDG_DATA_HOME $HOME/.local/share
test -n "$XDG_STATE_HOME"; or set -gx XDG_STATE_HOME $HOME/.local/state
test -n "$CARGO_HOME"; or set -gx CARGO_HOME $XDG_DATA_HOME/cargo

set -gx LESSHISTFILE $XDG_STATE_HOME/less/history
mkdir -p $XDG_STATE_HOME/less
