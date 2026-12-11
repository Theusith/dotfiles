#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
PS1='[\u@\h \W]\$ '

alias atualizar='sudo pacman -Syu'
alias ll='ls -lah'

limpar() {
    local orfaos
    orfaos=$(pacman -Qdtq)
    if [ -n "$orfaos" ]; then
        sudo pacman -Rns $orfaos
    else
        echo "Nenhum pacote órfão pra remover."
    fi
}
