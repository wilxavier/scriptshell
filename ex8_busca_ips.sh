#!/bin/bash
# Aluno: S Ten Xavier
# Exercício 8 - Busca de Endereços IP: Procure endereços IPs em arquivos de 
# um diretório e exiba quantos arquivos contêm IPs e a quantidade total de IPs encontrados.

DIR="$1"

if [ ! -d "$DIR" ]; then
	echo "Erro: diretório inválido: $DIR"
	exit 1
fi

# Regex IPv4 válido (0-255 em cada octeto)
REGEX_IP='(25[0-5]|2[0-4][0-9]|1[0-9]{2}|[1-9]?[0-9])\.(25[0-5]|2[0-4][0-9]|1[0-9]{2}|[1-9]?[0-9])\.(25[0-5]|2[0-4][0-9]|1[0-9]{2}|[1-9]?[0-9])\.(25[0-5]|2[0-4][0-9]|1[0-9]{2}|[1-9]?[0-9])'

ARQUIVOS=$(grep -RIlE --binary-files=without-match "$REGEX_IP" "$DIR" 2>/dev/null | wc -l)
TOTAL_IPS=$(grep -RohE --binary-files=without-match "$REGEX_IP" "$DIR" 2>/dev/null | wc -l)

echo "Arquivos que contêm IPs: $ARQUIVOS"
echo "Quantidade total de IPs encontrados: $TOTAL_IPS"