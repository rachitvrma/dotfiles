set -l ud $XDG_CONFIG_HOME/user-dirs.dirs
if test -r $ud
    for line in (string match -r '^XDG_\w+_DIR=.*' < $ud)
        set -l kv (string split -m1 = -- $line)
        set -l val (string trim -c '"' -- $kv[2])
        set -gx $kv[1] (string replace '$HOME' $HOME -- $val)
    end
end
