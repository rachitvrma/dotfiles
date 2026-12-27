status is-interactive; or return

set -gx GPG_TTY (tty)

command -q tv; and tv init fish | source
command -q carapace; and carapace _carapace fish | source
command -q pay-respects; and pay-respects fish --alias | source

# FZF stuff
if command -q fzf
    set -gx FZF_DEFAULT_OPTS "--height 40% --prompt '⟫ '"
    if test -f ~/.config/fzf/themes/noctalia.fish
        source ~/.config/fzf/themes/noctalia.fish
    end
end

command -q starship; and starship init fish | source
# command -q direnv; and direnv hook fish | source
command -q devenv; and devenv hook fish | source
# zoxide stays last
command -q zoxide; and zoxide init fish | source
