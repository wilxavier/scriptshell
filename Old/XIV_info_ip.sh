#!/bin/bash
# Aluno: S Ten Xavier

# Q14: Consultar geolocalização de uma lista de IPs via API ip-api.com.

while read -r IP; do
    [ -z "$IP" ] && continue
    DADOS=$(curl -s "http://ip-api.com/json/$IP")
    echo "IP: $(echo $DADOS | jq -r '.query') | País: $(echo $DADOS | jq -r '.country') | Cidade: $(echo $DADOS | jq -r '.city') | ISP: $(echo $DADOS | jq -r '.isp')"
done < "$1"