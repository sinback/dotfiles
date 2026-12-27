#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '

alias hyprconf='vim ~/.config/hypr/hyprland.lua'

export VISUAL="vim"
export EDITOR="$VISUAL"

# pyenv
export PYENV_ROOT="$HOME/.pyenv"
[[ -d $PYENV_ROOT/bin ]] && export PATH="$PYENV_ROOT/bin:$PATH"
eval "$(pyenv init - bash)"

# local scripts (see dotfiles repo)
export PATH="${PATH}:~/.local/bin"

# rust
export PATH="$HOME/.cargo/bin:$PATH"

# neovim is good
alias vim="nvim"

# Bluetooth helpers (btconnect, btdisconnect, btmac)
[ -f "$HOME/.local/lib/bt-helpers.sh" ] && source "$HOME/.local/lib/bt-helpers.sh"
. "$HOME/.cargo/env"

# khal should use system python install
alias khal='PYENV_VERSION=system khal'

# ssh-agent
export SSH_AUTH_SOCK="$XDG_RUNTIME_DIR/ssh-agent.socket"
