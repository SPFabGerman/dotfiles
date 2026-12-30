# Dotfiles TODOs

## Things to try out
- BTRFS for home partition
- Make nix store it's own partition, so that it is reusable by other operating systems

## NixOS
- Maybe disable channels entirely?
- Setup cpupower and TLP for power saving measures
- Debug why nvidia gpu drivers won't enter d3cold power state on NixOS.

## Niri
- Nicer Waybar and SwayNC setup
- Check out Noctalia Shell (or other Quickshell)
- Move cursor when scrolling layout via Touchpad

## Fish
- Add preview for abbreviations
- Add CWD follower (A good implementation requires the `fish_focus_in` event, which needs https://github.com/fish-shell/fish-shell/issues/12273 to be adressed first.)
- Maybe try out zoxide?

## Neovim
- Spell checking
- Can movements with mouse be counted as jumps, so that I can cycle through them with the jumplist?
- Open folds during incremental searches (either with / or snacks.picker)

## LF
Config changes:
- Free up hjkl keys for movement
- Add a way to toggle numbers for faster jumps
- Check out different modes?

Code Fixes:
- Optimize calcdirsize by also saving values for subdirs
- Fix calcdirsize aborting on one unreadable file (maybe with an option to either abort with error, ignore silently or somehow inform the user?)
- Add configurable timeout for automatic calcdirsize operations
- Add on-cd to on-init to documentation
- Add error information to logs (particularly from parsing rulerfile)
- Maybe talk about deprecating setfilter, as it can be trivially achieved by applying arguments to filter (check that in the code) and using a push command or inline by using a cmap command and deleting the current text
- Fix issue when arguments are applied to filter the incfilter is not updated initially.
- Add feature where arguments can be applied to filter command to search and other commands too (possibly even single letter commands like mark-load)
- Better behavior when directories are symlinked. (Treated as identical?)

## Kitty
- Different background color for active tab

## Dotfiles Repo
- Add a Readme
- dot script: add code to update all git submodules
- Add code to regularly check for dirty (untracked or not commited) stuff in the dotfiles repo and inform the user
- Look into git hooks (see also https://pre-commit.com/)
- Find a way to do nightly commits of the dotfiles repo to avoid accidental loss of data.
- Setup signing of git commits
- dot script: add code to setup enabled systemd user services (This can't be done by stow, because systemd doesn't load symlinked directories.)

## Other
- Add a Display Manager?
- Network Manager System Tray?
- Add Bluetooth support
- Add a general purpose archiving utility (archiver, atool, ouch, ...)
- Look into ways to create widgets window-manager agnostic (e.g. eww)
- Checkout new FZF options
- Setup ssh agent
- Find a way to fetch new git commits in the background after going into a git repository

# Currently unused

## ZSH
- Go through defined options and clean some up
- Check that no aliases are used in init files; define aliases only at end and disable alias expansion for initialization
- Make forward slash (and maybe other things too) a word seperator
- Maybe try out zsh-autocomplete?

## Emacs
- Rework keybindings for Indentation und Completion
- Show help buffers in same window, if a help window already exists
- Improve Surround code
- Add bindings to evaluate ELips code
- Rework all org-mode keybindings
- Implement flymake handling keybindings
- Factor out code for error-lens and jumplist into their own plugins
- Extend error lens support for other things too (Spellchecking)
- Add Grammar checking support

