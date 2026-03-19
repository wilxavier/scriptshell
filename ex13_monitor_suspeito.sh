#!/bin/bash
# Aluno: S Ten Xavier
# Exercício 13 - Monitoramento em Tempo Real: Monitore um diretório e 
#alerte sobre novos arquivos e executáveis (.sh, .exe, .bin).

DIR=$1
inotifywait -m -e create,moved_to "$DIR" --format '%f' | while read ARQUIVO
do
    [ ! -d "$DIR" ] && exit 0
    echo "Alerta: Novo arquivo adicionado: $ARQUIVO"
    case "$ARQUIVO" in
        *.sh|*.exe|*.bin) echo "ALERTA CRÍTICO: Arquivo executável suspeito identificado ($ARQUIVO)!" ;;
    esac
done