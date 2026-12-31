# .bashrc

[[ $- == *i* ]] && source -- /usr/share/blesh/ble.sh --attach=none

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='eza'
alias ll='eza -l --icons --git --group-directories-first --no-permissions --no-user'
alias lt='eza --tree --level=2 --icons --git --git-ignore'
alias cat='bat --plain'
alias nv='nvim'
alias y='yazi'

PS1='[\u@\h \W]\$ '

eval "$(starship init bash)"
eval "$(zoxide init bash)"

[[ ${BLE_VERSION-} ]] && ble-attach


