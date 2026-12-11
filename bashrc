#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
source /usr/share/git/completion/git-prompt.sh
PS1='\[\e[1;32m\]\u@\h\[\e[0m\] \[\e[1;34m\]\w\[\e[0m\]\[\e[33m\]$(__git_ps1 " (%s)")\[\e[0m\]\n\$ '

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
# Boas-vindas
figlet -f slant "Bem-vindo, Cite" | lolcat
fastfetch
