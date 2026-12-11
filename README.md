# dotfiles

Minhas configurações do Arch Linux com KDE Plasma.

## O que tem aqui

- `bashrc`: aliases (`atualizar`, `ll`) e a função `limpar`, que remove pacotes órfãos
- `kitty/`: configuração do terminal kitty
- `servicemenus/`: menus do Dolphin (abrir kitty na pasta, enviar por Bluetooth via Blueman)

## Como instalar

    git clone git@github.com:Theusith/dotfiles.git ~/dotfiles
    ~/dotfiles/install.sh

O script instala as dependências com o pacman e cria links simbólicos
dos arquivos deste repositório para os locais que cada programa espera
(`~/.bashrc`, `~/.config/...`). Se já existir um arquivo no lugar,
ele é renomeado para `.bak` antes, então nada é perdido.
