#!/bin/bash
# Aluno: S Ten Xavier

# Q5: Do arquivo /etc/passwd, mostra o usuário e o nome completo de cada usuário do sistema (campos 1 e 5) separados por um TAB.

# cut extrai as colunas 1 e 5; tr troca o delimitador ':' pelo TAB (\t)
echo "Os Usuários e Nome completo destes usuários são:"
cut -d: -f1,5 /etc/passwd | tr ':' '\t'