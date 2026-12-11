# dotfiles

Minhas configurações do Arch Linux com KDE Plasma.

## O que tem aqui

- `bashrc`: aliases (`atualizar`, `ll`) e a função `limpar`, que remove pacotes órfãos
- `kitty/`: configuração do terminal kitty
- `servicemenus/`: menus do Dolphin (abrir kitty na pasta, enviar por Bluetooth via Blueman)

## Como instalar

Os arquivos ficam nesta pasta e são ligados aos locais originais com links simbólicos:

    ln -s ~/dotfiles/bashrc ~/.bashrc
    ln -s ~/dotfiles/kitty ~/.config/kitty
    ln -s ~/dotfiles/servicemenus ~/.local/share/kio/servicemenus
