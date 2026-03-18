#!/bin/bash
# Aluno: S Ten Xavier

# Q10: Listar arquivos, contar por extensão e alertar sobre arquivos sem extensão.

DIR=$1
EXTENSOES=""

for ARQUIVO in "$DIR"/*; do
    if [ -f "$ARQUIVO" ]; then
        NOME=$(basename "$ARQUIVO")
        if [[ "$NOME" != *.* ]]; then
            echo "ALERTA: $NOME não tem extensão!"
        else
            EXT="${NOME##*.}"
            EXTENSOES="$EXTENSOES $EXT"
        fi
    fi
done
echo "$EXTENSOES" | tr ' ' '\n' | grep -v '^$' | sort | uniq -c