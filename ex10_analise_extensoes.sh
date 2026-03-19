#!/bin/bash
# Aluno: S Ten Xavier
# Exercício 10 - Análise de extensões: Liste arquivos de um diretório, 
# conte por tipo e alerte sobre arquivos sem extensão.

DIR="$1"

if [ ! -d "$DIR" ]; then
    echo "Erro: diretório inválido: $DIR"
    exit 1
fi

declare -A CONTAGEM_EXT
ENCONTROU_ARQUIVO=0

echo "Arquivos encontrados em $DIR:"

for ARQUIVO in "$DIR"/*; do
    if [ -f "$ARQUIVO" ]; then
        ENCONTROU_ARQUIVO=1
        NOME=$(basename "$ARQUIVO")
        echo "- $NOME"

        if [[ "$NOME" != *.* ]]; then
            echo "Alerta: O arquivo '$NOME' não tem extensão."
        else
            EXT="${NOME##*.}"
            CONTAGEM_EXT["$EXT"]=$((CONTAGEM_EXT["$EXT"] + 1))
        fi
    fi
done

if [ "$ENCONTROU_ARQUIVO" -eq 0 ]; then
    echo "Nenhum arquivo regular encontrado."
    exit 0
fi

echo
echo "Quantidade por extensão:"
for EXT in "${!CONTAGEM_EXT[@]}"; do
    echo "$EXT: ${CONTAGEM_EXT[$EXT]}"
done | sort