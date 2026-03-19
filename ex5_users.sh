#!/bin/bash
# Aluno: S Ten Xavier
# Exercício 5 - users.sh: Do arquivo /etc/passwd, mostra o usuário e o ]
# nome completo de cada usuário do sistema (campos 1 e 5) separados por um TAB.

cut -d: -f1,5 /etc/passwd | tr ':' '\t'