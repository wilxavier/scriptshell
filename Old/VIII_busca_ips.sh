#!/bin/bash
# Aluno: S Ten Xavier

# Q8: Escreva um script que procure endereços IPs em arquivos de um diretório e exiba quantos arquivos contêm IPs e a quantidade total de IPs encontrados.

DIR=${1:-"."}
REGEX_IP='[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}'

ARQUIVOS=$(grep -rlE "$REGEX_IP" "$DIR" | wc -l)
TOTAL_IPS=$(grep -roE "$REGEX_IP" "$DIR" | wc -l)

echo "Arquivos com IP: $ARQUIVOS"
echo "Total de IPs: $TOTAL_IPS"