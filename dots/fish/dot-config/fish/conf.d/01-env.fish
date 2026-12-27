# -g keeps PATH changes out of universal variables. Missing dirs are skipped.
fish_add_path -g $HOME/.local/bin $HOME/bin $CARGO_HOME/bin

set -l gobin $GOBIN
if test -z "$gobin"
    set -l gopath $GOPATH
    test -n "$gopath"; or set gopath $HOME/go
    set gobin $gopath/bin
end
fish_add_path -g --append $gobin

# Ruby gems
if command -q ruby
    fish_add_path -g --append (ruby -e 'puts Gem.user_dir')/bin
end

set -gx EDITOR nvim
set -gx VISUAL $EDITOR
