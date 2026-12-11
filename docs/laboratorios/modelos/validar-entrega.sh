#!/usr/bin/env bash
set -euo pipefail

arquivo="docs/workshop/SEU-USUARIO/entrega-didatica.md"

if [[ ! -f "$arquivo" ]]; then
  echo "ERRO: arquivo obrigatorio ausente: $arquivo" >&2
  exit 1
fi

for titulo in "## Identificação" "## Validação" "## Recuperação"; do
  if ! grep -Fxq -- "$titulo" "$arquivo"; then
    echo "ERRO: titulo obrigatorio ausente: $titulo" >&2
    exit 1
  fi
done

echo "OK: os tres titulos obrigatorios foram encontrados."
