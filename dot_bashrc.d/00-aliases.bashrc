# -*- mode: sh; sh-shell: bash -*-
if have lsd; then
  alias ls='lsd --group-directories-first --header'
  alias lt='ls --tree'
fi

alias l='ls -l'
alias ll='ls -l'
alias la='ls -a'
alias lla='ls -al'

alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'

alias ..='cd ..'
alias ...='cd ../..'
alias vim='nvim'
alias ex='nvim'
alias vi='nvim'
alias nano='nvim'
alias ovim='/run/current-system/sw/bin/vim'

if have bat; then
  alias cat='bat --paging=never'
fi

if have fastfetch; then
  alias ff='fastfetch'
fi

if have sl; then
  alias sl='sl -dFGl'
fi

if have btop; then
  alias btop='btop --force-utf'
fi
