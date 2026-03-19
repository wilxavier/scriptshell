#!/bin/bash
# Aluno: S Ten Xavier
# Exercicio 12 - Descompactação com Múltiplas Senhas: Tente descompactar 
#um ZIP usando as senhas de senhas.txt.

ZIP=$1
while read -r SENHA; do
    unzip -t -P "$SENHA" "$ZIP" &>/dev/null
    if [ $? -eq 0 ]; then
        echo "Senha correta encontrada: $SENHA"
        exit 0
    fi
done < senhas.txt
echo "Falha ao extrair, senha não encontrada."