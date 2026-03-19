#!/bin/bash
# Aluno: S Ten Xavier
# Exercício 1 - relacao.sh: Faça um script que receba dois números como parâmetro e mostra a 
# relação entre eles.

n1="$1"
n2="$2"

if ! [[ "$n1" =~ ^-?[0-9]+$ && "$n2" =~ ^-?[0-9]+$ ]]; then
    echo "Erro: informe apenas números inteiros."
    exit 1
fi

if [ "$n1" -lt "$n2" ]; then
    echo "$n1 é menor que $n2"
elif [ "$n1" -gt "$n2" ]; then
    echo "$n1 é maior que $n2"
else
    echo "$n1 é igual a $n2"
fi