#!/usr/bin/env sh
# Hook de commit: roda o comando único de verificação do projeto.
# Instalar (só depois que o comando existir):
#   cp <este arquivo> .githooks/pre-commit && chmod +x .githooks/pre-commit
#   git config core.hooksPath .githooks
# O "git config" não vai no clone: registre-o no preparo do ambiente, no README.
# Ajuste a última linha para o comando do AGENTS.md do projeto. Não junte
# comandos com "|": a falha do lado esquerdo do pipe passaria.
# Não faz: não verifica só o que está em stage (roda sobre a árvore de trabalho)
# e pode ser pulado com --no-verify; a garantia é o CI.
# Atenção: core.hooksPath desliga os hooks de .git/hooks (inclusive gitleaks).
# Projeto que já usa o framework pre-commit deve declarar um hook "local" nele.
set -eu

npm run verificar
