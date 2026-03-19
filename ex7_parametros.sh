#!/bin/bash
# Aluno: S Ten Xavier
# Exercício 7 - parametros.sh: Faça um script que mostra na tela todos os parâmetros 
# recebidos na linha de comando, contando-os.

CONTADOR=1
while [ $# -gt 0 ]; do
    echo "Parâmetro $CONTADOR: $1"
    CONTADOR=$((CONTADOR + 1))
    shift
done