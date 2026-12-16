# Arquitetura

> Para quem vai assumir o código. Leia na ordem: este arquivo, `CONTRIBUINDO.md` e `GLOSSARIO.md`.
> **O quê e para quem:** `docs/product/spec.md`. **Em que pé está:** `ROADMAP.md`. **Por quê:** `docs/architecture/adr/`.
> Última revisão: AAAA-MM-DD. Se o código divergir deste texto, o código vence e este texto deve ser corrigido no mesmo commit.

## 1. Visão geral
<!-- 3 a 5 linhas: o que o sistema é, para quem, escala esperada. Diagrama de contêineres em ASCII ou Mermaid. -->

| Parte | Pasta | Tecnologia e versão |
| --- | --- | --- |
|  |  |  |

## 2. Estrutura do código
<!-- Pacotes/áreas, o que cada uma faz, quem pode depender de quem. Apontar o resumo de cada pacote. -->

## 3. Caminho de uma requisição
<!-- Da entrada até o banco: proxy, autenticação, autorização, idempotência, serviço, persistência, erro. -->

## 4. Segurança e privacidade em uma página
| Tema | Como está resolvido | Onde |
| --- | --- | --- |
|  |  |  |

## 5. Testes
Comandos exatos: `README.md` (fonte única).

| Onde | O quê | Pré-requisitos (Docker em execução, portas, variáveis) |
| --- | --- | --- |
|  |  |  |

## 6. Integrações externas
<!-- Cada sistema externo: o que enviamos/recebemos, contrato (payload, webhook), quem depende de quê, onde ficam as chaves (no cofre, não aqui). -->

| Sistema | Direção | Contrato | Quem depende |
| --- | --- | --- | --- |
|  |  |  |  |

## 7. Implantação e operação
<!-- Como sobe, limites de recursos, backup e restauração testados, o que depende de autorização. Detalhes no docs/runbook.md. -->

## 8. Onde fica cada tipo de decisão
| Pergunta | Documento |
| --- | --- |
| O que deve fazer? | `docs/product/spec.md` |
| Em que pé está? | `ROADMAP.md` |
| Por que é assim? | `docs/architecture/adr/` |
| Como contribuir? | `docs/CONTRIBUINDO.md` |
