#####
#####   ~/.bashrc
#####

# Prompt
PS1='\[\033[36m\]\u\[\033[00m\]@\[\033[36m\]\h \[\033[01;32m\][\[\033[00m\]\W\[\033[01;32m\]] \[\e[00m\]-> '

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

# Environment Variables
VISUAL="/usr/bin/nvim"
EDITOR="/usr/bin/nvim"

# Niceties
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
