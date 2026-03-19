#!/bin/bash
# Aluno: S Ten Xavier
# Exercício 2 - zerador.sh: Faça um script que receba um número e o diminua até chegar a zero, mostrando na tela cada passo, em uma mesma linha.


NUMERO="$1"

if ! [[ "$NUMERO" =~ ^[0-9]+$ ]]; then
    echo "Erro: informe um número inteiro maior ou igual a zero."
    exit 1
fi

while [ "$NUMERO" -ge 0 ]; do
    echo -n "$NUMERO "
    NUMERO=$((NUMERO - 1))
done
echo