#
# ~/.bashrc
#

# If not running interactively, don't do anything
[[ $- != *i* ]] && return

alias ls='ls --color=auto'
alias grep='grep --color=auto'
source /usr/share/git/completion/git-prompt.sh
eval "$(starship init bash)"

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


function y() {
	local tmp cwd; tmp="$(mktemp -t "yazi-cwd.XXXXXX")"
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ "$cwd" != "$PWD" ] && [ -d "$cwd" ] && builtin cd -- "$cwd" || builtin true
	command rm -f -- "$tmp"
}
