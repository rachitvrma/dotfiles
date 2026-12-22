set shell := ["bash", "-euo", "pipefail", "-c"]

# Plain `just` lists all the commands available
default:
    @just --list

# --- dotfiles ---------------------------------------------------------------

# just dry                     everything
# just dry ~/.config/fish      specific targets
dry *targets:
    chezmoi diff {{ targets }}

install *targets:
    chezmoi apply -v {{ targets }}

# Stop managing files, but leave them in $HOME
forget +targets:
    chezmoi forget {{ targets }}

# Delete from both the source and $HOME (chezmoi asks first)
delete +targets:
    chezmoi destroy {{ targets }}

# Render the scripts and run ShellCheck on them
check:
    for f in .chezmoiscripts/*.sh.tmpl; do echo "Checking $f"; chezmoi execute-template < "$f" | shellcheck -; done

# --- Fedora -----------------------------------------------------------------

# Pull dotfiles and apply them
sync:
    chezmoi update -v

# Upgrade system packages
update:
    sudo dnf upgrade --refresh

# Remove unused packages and cached data
clean:
    sudo dnf autoremove
    sudo dnf clean all
