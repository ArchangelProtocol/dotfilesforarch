#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
# Cyberpunk prompt: red prompt, bold cyan typed commands, reset before output
PS1='\[\e[38;2;255;0;85m\][\u@\h \W]\$ \[\e[1;38;2;0;255;200m\]'
trap 'printf "\033[0m"' DEBUG
