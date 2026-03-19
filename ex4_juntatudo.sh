#!/bin/bash
# Aluno: S Ten Xavier
# Exercício 4 - juntatudo.sh: Faça um script que mostra na tela todos os parâmetros 
# recebidos na linha de comando "grudados", como uma única palavra.

echo "$*" | tr -d ' '