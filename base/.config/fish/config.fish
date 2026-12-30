# WARN: This may not be desirable to set, as some programs expect a POSIX shell under $SHELL.
# This is particularly relevant when something relies on executing complex commands with '$SHELL -c ...'.
set -gx SHELL $(type -p fish)
fenv source ~/.profile

if status is-interactive
    set fish_greeting
    oh-my-posh init fish --config ~/.config/oh-my-posh-theme-powerlevel.omp.json | source
end
