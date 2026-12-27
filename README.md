# My Dotfiles

GNU Stow manages the files in `dots/`. Each directory under `dots/` is an
independent Stow package, organised by application or a closely related group
of applications.

## Requirements

- GNU Stow
- `just`

## Installation

Clone the repository and enter it:

```bash
git clone https://github.com/rachitvrma/dotfiles ~/dotfiles
cd ~/dotfiles
```

Install every package:

```bash
just install
```

Install only selected packages:

```bash
just install bash fish nvim kitty
```

Preview what Stow would do:

```bash
just dry
just dry nvim kitty
```

List available packages:

```bash
just packages
```

## Uninstallation

Uninstall selected packages:

```bash
just uninstall nvim kitty
```

Uninstall every package:

```bash
just uninstall
```

The all-packages operation displays the package list and asks for confirmation.

Delete selected packages from both your home directory and this repository:

```bash
just delete nvim kitty
```

`just delete` requires at least one package argument. It displays the selected
packages and asks you to type `delete` before running `stow -D` and permanently
removing their source directories from `dots/`. Use `just uninstall` instead
when you only want to remove symlinks while keeping the source configurations.

## Notes

- `.stowrc` points Stow at `dots/`, enables `--dotfiles`, and disables directory
  folding. Files are therefore linked individually into `$HOME`.
- `just install` also applies restrictive permissions to `~/.gnupg` and
  `~/.ssh`; `~/.ssh/config` is set to mode `600`.
- The `pkgs.list` and `pkgs_aur.list` files are the existing Arch Linux package
  lists. They are retained as reference/provisioning files and are not consumed
  by the Stow recipes.
- `scripts/20-load-dconf.sh` expects `.dconf/settings.ini`. Export your settings
  into that file with `dconf dump / > .dconf/settings.ini` when you want to track
  them.
- Back up GPG keys securely before migrating to another machine. Do not commit
  private keys or credentials to this repository.

## Cleaning up Stow backups

Stow conflict backups are saved with the `.pre-stow` suffix.

### View backups

**Bash:**
```bash
trash_dir="${XDG_DATA_HOME:-$HOME/.local/share}/Trash"

find "$HOME" \
    -path "$trash_dir" -prune -o \
    -name '*.pre-stow' -prune -print
```

**Fish:**
```fish
set -l data_home "$HOME/.local/share"

if set -q XDG_DATA_HOME
    set data_home "$XDG_DATA_HOME"
end

set -l trash_dir "$data_home/Trash"

find "$HOME" \
    -path "$trash_dir" -prune -o \
    -name '*.pre-stow' -prune -print
```

### Move backups to trash

**Bash:**
```bash
find "$HOME" \
    -path "$trash_dir" -prune -o \
    -name '*.pre-stow' -prune -exec trash-put {} +
```

**Fish:**
```fish
find "$HOME" \
    -path "$trash_dir" -prune -o \
    -name '*.pre-stow' -prune -exec trash-put {} +
```

View and restore trashed items:

```bash
trash-list
trash-restore
```

### Permanently delete backups

**Bash:**
```bash
find "$HOME" \
    -path "$trash_dir" -prune -o \
    -name '*.pre-stow' -prune -exec rm -rf -- {} +
```

**Fish:**
```fish
find "$HOME" \
    -path "$trash_dir" -prune -o \
    -name '*.pre-stow' -prune -exec rm -rf -- {} +
```

**Note:** Review the results of the view command before deleting anything. Permanent deletion cannot be undone.

To empty the entire trash instead (not just Stow backups):

```bash
trash-empty
```
