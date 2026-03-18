cp ./*#!/bin/bash
# Aluno: S Ten Xavier

# Q12: Tentar descompactar um ZIP usando uma wordlist (senhas.txt).

# Verifica se o arquivo ZIP foi informado
if [ -z "$1" ]; then
    echo "Uso: $0 <arquivo.zip>"
    echo "Tentará descompactar o .zip usando senhas do arquivo senhas.txt"
    exit 1
fi

ZIP="$1"
WORDLIST="senhas.txt"

# Validação do arquivo ZIP
if [ ! -f "$ZIP" ]; then
    echo "Erro: Arquivo '$ZIP' não encontrado."
    exit 1
fi

# Validação da wordlist
if [ ! -f "$WORDLIST" ]; then
    echo "Erro: Arquivo de senhas '$WORDLIST' não encontrado."
    exit 1
fi

echo "Iniciando tentativa de descompacta..."
echo "Arquivo: $ZIP"
echo "Testando senhas de: $WORDLIST"
echo "---"

# Loop para testar cada senha
while read -r SENHA; do
    # Testa a senha sem extrair arquivo (-t), silenciosamente (&>/dev/null)
    unzip -t -P "$SENHA" "$ZIP" &>/dev/null
    
    # Verifica se o teste foi bem-sucedido ($? = 0)
    if [ $? -eq 0 ]; then
        echo "Senha correta encontrada: $SENHA"
        echo "Para extrair, execute: unzip -P '$SENHA' '$ZIP'"
        exit 0
    fi
done < "$WORDLIST"

echo "Nenhuma senha funcionou. Senha não encontrada na wordlist."