# Set the variable, early. Do NOT call fish_vi_key_bindings later:
# it resets bindings that tool integrations have already made.
set -g fish_key_bindings fish_vi_key_bindings
