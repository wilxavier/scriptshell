#!/bin/bash
# Aluno: S Ten Xavier
# Exercício 6 - shells.sh: Do arquivo /etc/passwd, mostra todos os shells 
#(último campo) que os usuários usam. Não mostrar linhas repetidas.

cut -d: -f7 /etc/passwd | sort | uniq