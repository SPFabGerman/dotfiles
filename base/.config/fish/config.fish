# WARN: This may not be desirable to set, as some programs expect a POSIX shell under $SHELL.
# This is particularly relevant when something relies on executing complex commands with '$SHELL -c ...'.
set -gx SHELL $(type -p fish)
fenv source ~/.profile
set --path XDG_DATA_DIRS "$XDG_DATA_DIRS"
set --path XDG_CONFIG_DIRS "$XDG_CONFIG_DIRS"

if status is-interactive
    set fish_greeting
    oh-my-posh init fish --config ~/.config/oh-my-posh-theme-powerlevel.omp.json | source
end
