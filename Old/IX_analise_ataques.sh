#!/bin/bash
# Aluno: S Ten Xavier

# Q9: Script para análise de logs: Top 5 IPs, contagem de falhas e extração de acessos da madrugada (00h-03h).

LOG=$1
[ ! -f "$LOG" ] && exit 1

echo "--- Top 5 IPs ---"
grep -oE '[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}' "$LOG" | sort | uniq -c | sort -nr | head -5

echo "Falhas de login: $(grep -Ei "failed|failure" "$LOG" | wc -l)"

grep -E '(0[0-2]:[0-5][0-9]|03:00)' "$LOG" > ataques_madrugada.log