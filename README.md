# My Arch Linux Dotfiles

## Requirements
- `just`
- GNU Stow (for `stow` commands)

## Installation
Run this to install dotfiles.
```bash
git clone --depth=1 https://github.com/rachitvrma/dotfiles ~/dotfiles
cd ~/dotfiles
just install
```

## Important notes

> [!note]
> Remember to run `dconf dump / > .dconf/settings.ini` in the source
> directory of dotfiles, so that dconf settings are tracked.

## Todo list
- [ ] Create a `~/.netrc`
