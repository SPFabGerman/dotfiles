set -gx SHELL $(which fish)
fenv source ~/.profile
set --path XDG_DATA_DIRS "$XDG_DATA_DIRS"
set --path XDG_CONFIG_DIRS "$XDG_CONFIG_DIRS"

if status is-interactive
    set fish_greeting
    oh-my-posh init fish --config ~/.config/oh-my-posh-theme-powerlevel.omp.json | source
end
