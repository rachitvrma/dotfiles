status is-interactive; or return

set -gx GPG_TTY (tty)

command -q tv; and tv init fish | source
command -q carapace; and carapace _carapace fish | source
command -q pay-respects; and pay-respects fish --alias | source
command -q fzf; and set -gx FZF_DEFAULT_OPTS "--height 40% --prompt '⟫ '"
command -q starship; and starship init fish | source
# direnv: NixOS (programs.direnv) already hooks fish.
command -q devenv; and devenv hook fish | source
# zoxide stays last
command -q zoxide; and zoxide init fish | source
