# .bashrc

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='eza'

PS1='[\u@\h \W]\$ '

eval "$(starship init bash)"
eval "$(zoxide init bash)"

