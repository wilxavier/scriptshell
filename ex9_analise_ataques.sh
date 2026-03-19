#!/bin/bash
# Aluno: S Ten Xavier
# Exercício 9 - Análise de Logs: Identifique os 5 IPs que mais tentaram se conectar, 
# conte falhas e extraia acessos entre 00h-03h.
# Execute assim: ./ex9_analise_ataques.sh /var/log/auth.log

LOG=$1

if [ -z "$LOG" ]; then
	echo "Uso: ./ex9_analise_ataques.sh <arquivo_log>"
	echo "Exemplo: ./ex9_analise_ataques.sh ./meu_teste.log"
	exit 1
fi

if [ ! -f "$LOG" ]; then
	echo "Erro: arquivo não encontrado: $LOG"
	echo "No WSL/Kali, /var/log/auth.log pode não existir."
	echo "Crie um log de teste e passe o caminho dele como parâmetro."
	exit 1
fi

echo "Top 5 IPs com mais conexões:"
grep -oE '[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}' "$LOG" | sort | uniq -c | sort -nr | head -5

echo "Tentativas de login falhas: $(grep -Ei "failed|failure" "$LOG" | wc -l)"

grep -E '0[0-3]:[0-5][0-9]' "$LOG" > ataques_madrugada.log
echo "Arquivo gerado: ataques_madrugada.log"