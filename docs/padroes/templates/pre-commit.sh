#!/usr/bin/env sh
# Hook de commit: roda o comando único de verificação do projeto.
# Instalar: cp <este arquivo> .githooks/pre-commit && chmod +x .githooks/pre-commit
#           git config core.hooksPath .githooks
# Ajuste VERIFICAR para o comando registrado no AGENTS.md do projeto.
# Não faz: não verifica só o que está em stage (roda sobre a árvore de trabalho)
# e pode ser pulado com --no-verify; a garantia é o CI.
# Atenção: core.hooksPath desliga hooks em .git/hooks. Projeto que já usa o
# framework pre-commit deve declarar um hook "local" nele, não usar este arquivo.
set -eu

VERIFICAR="${VERIFICAR:-npm run verificar}"

echo "pre-commit: $VERIFICAR"
if ! sh -c "$VERIFICAR"; then
  echo "pre-commit: verificação falhou; corrija antes do commit." >&2
  exit 1
fi
