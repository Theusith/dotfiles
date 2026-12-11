#!/usr/bin/env bash
# Instala os dotfiles: dependências e links simbólicos
set -e

DOTFILES="$HOME/dotfiles"

# ---------- Dependências ----------
PACOTES=(
    kitty starship zoxide yazi fzf fd ripgrep
    fastfetch figlet lolcat blueman kate ttf-hack-nerd pacman-contrib fakeroot
)

echo "Instalando pacotes..."
sudo pacman -S --needed "${PACOTES[@]}"

# ---------- Links ----------
link() {
    local origem="$DOTFILES/$1"
    local destino="$2"

    mkdir -p "$(dirname "$destino")"

    if [ -L "$destino" ]; then
        echo "✔ já linkado: $destino"
        return
    fi

    if [ -e "$destino" ]; then
        mv "$destino" "$destino.bak"
        echo "↪ backup criado: $destino.bak"
    fi

    ln -s "$origem" "$destino"
    echo "✚ linkado: $destino"
}

link bashrc        "$HOME/.bashrc"
link kitty         "$HOME/.config/kitty"
link fastfetch     "$HOME/.config/fastfetch"
link yazi          "$HOME/.config/yazi"
link starship.toml "$HOME/.config/starship.toml"
link servicemenus  "$HOME/.local/share/kio/servicemenus"
link inputrc       "$HOME/.inputrc"

mkdir -p "$HOME/.config/systemd/user"
link systemd/checar-atualizacoes.service "$HOME/.config/systemd/user/checar-atualizacoes.service"
link systemd/checar-atualizacoes.timer   "$HOME/.config/systemd/user/checar-atualizacoes.timer"

systemctl --user daemon-reload
systemctl --user enable --now checar-atualizacoes.timer

echo "Pronto! Abra um terminal novo."
