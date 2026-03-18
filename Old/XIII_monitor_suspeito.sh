#!/bin/bash
# Aluno: S Ten Xavier

# Q13: Monitoramento em tempo real de novos arquivos e alerta para executáveis (.sh, .exe, .bin).

DIR=$1
inotifywait -m -e create,moved_to "$DIR" --format '%f' | while read ARQUIVO
do
    [ ! -d "$DIR" ] && exit 0
    echo "Novo arquivo: $ARQUIVO"
    case "$ARQUIVO" in
        *.sh|*.exe|*.bin) echo "🔥 ALERTA CRÍTICO: Executável identificado!" ;;
    esac
done