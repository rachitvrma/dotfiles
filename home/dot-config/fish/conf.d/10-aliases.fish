status is-interactive; or return

if command -q lsd
    alias ls 'lsd --group-directories-first --header'
    alias lt 'ls --tree'
end
alias l 'ls -l'
alias ll 'ls -l'
alias la 'ls -a'
alias lla 'ls -al'

alias rm 'rm -i'
alias cp 'cp -i'
alias mv 'mv -i'

alias .. 'cd ..'
alias ... 'cd ../..'
for name in vim vi ex nano
    alias $name nvim
end
alias ovim /run/current-system/sw/bin/vim

command -q bat; and alias cat 'bat --paging=never'
command -q fastfetch; and alias ff fastfetch
command -q sl; and alias sl 'sl -dFGl'
command -q btop; and alias btop 'btop --force-utf'
