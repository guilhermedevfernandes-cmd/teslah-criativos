#!/usr/bin/env bash
# Cria a pasta de um criativo novo a partir de criativos/_modelo.
# Uso: ferramentas/novo-criativo.sh telhado-ao-amanhecer
set -euo pipefail

if [ $# -ne 1 ]; then
  echo "Uso: ferramentas/novo-criativo.sh nome-do-criativo" >&2
  exit 1
fi

nome="$1"
if ! [[ "$nome" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]]; then
  echo "Nome só com minúsculas, números e hífen. Exemplo: telhado-ao-amanhecer" >&2
  exit 1
fi

raiz="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
destino="$raiz/criativos/$(date +%Y-%m)-$nome"

if [ -e "$destino" ]; then
  echo "Já existe: $destino" >&2
  exit 1
fi

cp -R "$raiz/criativos/_modelo" "$destino"
echo "Criado: criativos/$(basename "$destino")"
echo "Próximo passo: preencher criativos/$(basename "$destino")/roteiro.md"
