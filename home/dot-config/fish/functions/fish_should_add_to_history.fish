function fish_should_add_to_history
    # keep the default "leading space = private" behaviour
    string match -qr '^\s' -- $argv; and return 1
    # bash HISTIGNORE='ls:cd:exit'
    string match -qr '^\s*(ls|cd|exit)\s*$' -- $argv; and return 1
    return 0
end
