#!/bin/bash
# Aluno: S Ten Xavier
# Exercício 3 - substring.sh: Faça um script que receba duas palavras como parâmetro e verifica se a primeira palavra está contida dentro da segunda.

palavra1="$1"
palavra2="$2"

if echo "$palavra2" | grep -q "$palavra1"; then
    echo "$palavra1 está contida em $palavra2"
else
    echo "$palavra1 não está contida em $palavra2"
fi