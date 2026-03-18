#!/bin/bash
# Aluno: S Ten Xavier

# Q4: Faça um script que mostra na tela todos os parâmetros recebidos na linha de comando "grudados", como uma única palavra.

echo "Digite uma sequencia inicial de letras ou palavras:"
read -r texto

# tr -d ' ' remove os espaços entre os blocos de strings, deixando-os grudados
echo "Os caracteres ou palavras ficaram assim: $(echo "$texto" | tr -d ' ')"