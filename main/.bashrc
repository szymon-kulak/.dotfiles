#####
#####   ~/.bashrc
#####

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# Prompt
PS1='\[\e[36m\]\u\[\e[0m\]@\[\e[36m\]\h \[\e[1;32m\][\[\e[0m\]\W\[\e[1;32m\]] \[\e[0m\]-> '

# History Control
export HISTSIZE=10000
export HISTFILESIZE=10000
export HISTCONTROL=ignoredups

# Environment Variables
export VISUAL="/usr/bin/nvim"
export EDITOR="/usr/bin/nvim"

# Niceties
alias ..='cd ..'
alias ...='cd ../..'
alias shutdown='poweroff'
alias ls='ls --color=auto'
alias grep='grep --color=auto'

# Quick Configs
alias bashconf="$VISUAL ~/.bashrc"
alias bashsrc="source ~/.bashrc"
alias fetchconf="$VISUAL ~/.config/fastfetch/config.jsonc"
alias swayconf="$VISUAL ~/.config/sway/config"
alias hyprconf="$VISUAL ~/.config/hypr/hyprland.lua"
alias termconf="$VISUAL ~/.config/alacritty/alacritty.toml"
alias vimconf="$VISUAL ~/.config/nvim/init.lua"

# Quick Traversal
alias dots="cd ~/.dotfiles"

# Custom Commands
mkcd() {
    mkdir -p -- "$1" && cd -P -- "$1"
}

# Arch Specific
alias update="paru -Syu"
alias yoink="sudo pacman -S"
alias yeet="sudo pacman -Rns"

# Once a larper, always a larper
clear
sleep 0.1 && fastfetch
