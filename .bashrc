#
# ~/.bashrc
#

# Activate vi mode with <Escape>:
set -o vi

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
alias v='nvim'
alias vim='nvim'
alias f='ranger'
alias m='rmpc'
PS1='[\u@\h \W]\$ '

export PATH=~/.local/bin:$PATH
export XDG_SESSION_TYPE="x11"
#export XDG_SESSION_BUS_ADDRESS="" # don't need to set this one?
#export XDG_RUNTIME_DIR="" # don't need to set this one?
