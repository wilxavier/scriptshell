#!/bin/bash
# Aluno: S Ten Xavier
# Exercício 10 - Análise de extensões: Liste arquivos de um diretório, 
# conte por tipo e alerte sobre arquivos sem extensão.

DIR=$1
EXTENSOES=""

for ARQUIVO in "$DIR"/*; do
    if [ -f "$ARQUIVO" ]; then
        NOME=$(basename "$ARQUIVO")
        if [[ "$NOME" != *.* ]]; then
            echo "Alerta: O arquivo '$NOME' não tem extensão."
        else
            EXT="${NOME##*.}"
            EXTENSOES="$EXTENSOES $EXT"
        fi
    fi
done
echo "$EXTENSOES" | tr ' ' '\n' | grep -v '^$' | sort | uniq -c