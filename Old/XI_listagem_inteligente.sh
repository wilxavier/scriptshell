#!/bin/bash
# Aluno: S Ten Xavier

# Q11: Listar os 10 maiores arquivos de um diretório com nome e tamanho, validando a existência do diretório.

DIR=$1
if [ ! -d "$DIR" ]; then echo "Erro: Diretório não existe"; exit 1; fi

du -ah "$DIR" 2>/dev/null | sort -rh | head -n 10