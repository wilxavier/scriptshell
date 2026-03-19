#!/bin/bash
# Aluno: S Ten Xavier

# Q6: Do arquivo /etc/passwd, mostra todos os shells (último campo) que os usuários usam. Não mostrar linhas repetidas.

# cut pega a 7ª coluna; sort organiza para que o uniq remova as duplicatas
cut -d: -f7 /etc/passwd | sort | uniq