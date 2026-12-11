#!/usr/bin/env bash
# Avisa por notificação se houver atualizações do pacman

quantidade=$(checkupdates 2>/dev/null | wc -l)

if [ "$quantidade" -gt 0 ]; then
    notify-send "Atualizações disponíveis" \
        "$quantidade pacotes podem ser atualizados. Rode: atualizar" \
        --icon=system-software-update
fi
