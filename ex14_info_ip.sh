#!/bin/bash
# Aluno: S Ten Xavier
# Exercício 14 - Informações de IP: Consultar IP, País, Região, Cidade e ISP via API ip-api.com.

while read -r IP; do
    [ -z "$IP" ] && continue
    DADOS=$(curl -s "http://ip-api.com/json/$IP")
    echo "IP Consultado: $(echo $DADOS | jq -r '.query')"
    echo "País:          $(echo $DADOS | jq -r '.country')"
    echo "Região:        $(echo $DADOS | jq -r '.regionName')"
    echo "Cidade:        $(echo $DADOS | jq -r '.city')"
    echo "ISP (Provedor):$(echo $DADOS | jq -r '.isp')"
    echo "------------------------------------------"
done < "$1"