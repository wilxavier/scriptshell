#!/bin/bash
# Aluno: S Ten Xavier

# Q3: Faça um script que receba o nome de um arquivo e verifique se ele existe no diretório atual.

read -p "Digite o nome do arquivo: " arquivo

if [ -f "$arquivo" ]; then
    echo "O arquivo $arquivo existe."
else
    echo "O arquivo $arquivo não está no diretório atual."
fi