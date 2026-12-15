# Passagem de projeto

Objetivo: alguém que nunca viu o projeto roda os testes, acha onde mexer e sabe o que **não** pode fazer, **só com o repositório**, em cerca de uma hora.

## 1. Documentos mínimos de todo repositório (núcleo)

| Arquivo | Conteúdo mínimo | Fonte única de... |
| --- | --- | --- |
| `README.md` | O que é, para quem, como rodar e testar em poucos comandos, mapa de pastas com links | Porta de entrada |
| `docs/product/spec.md` (já existe no starter) | Histórias e critérios de aceite | O quê e para quem |
| `ROADMAP.md` (já existe) | Módulos, estado, riscos, pendências | Em que pé está |
| `docs/ARQUITETURA.md` ([template](templates/ARQUITETURA.md)) | Diagrama de contêineres, pacotes ou áreas, caminho de uma requisição, segurança em uma página, deploy, testes | Como as peças se encaixam |
| `docs/CONTRIBUINDO.md` ([template](templates/CONTRIBUINDO.md)) | Ambiente, fluxo (spec → teste → código → ROADMAP), onde colocar cada coisa, convenções, DoD, problemas comuns | Como trabalhar aqui |
| `docs/architecture/adr/` (já existe) | Uma decisão por arquivo, com o motivo e o gatilho de reavaliação | Por que é assim |
| `docs/GLOSSARIO.md` | Vocabulário do cliente (o código usa a palavra dele) | O que a palavra quer dizer |

## 2. Quando o projeto tem estes elementos, ganha mais um arquivo

| Elemento | Arquivo | Conteúdo |
| --- | --- | --- |
| Banco de dados | `docs/BANCO-DE-DADOS.md` | Convenções (nomes, tipos, índices, tempo, dinheiro), mapa de tabelas por módulo, como mudar o esquema (versionada, nunca editar migração aplicada, expandir→migrar→contrair), backup e restauração |
| Deploy próprio | `docs/runbook.md` | Subir, atualizar, restaurar, o que olhar quando cai, quem chamar |
| Versões publicadas | `CHANGELOG.md` | Formato "Keep a Changelog", versão semântica |
| API pública | contrato OpenAPI gerado do código e publicado em CI | Contrato de integração |

## 3. A "primeira hora" (critério de aceite da passagem)

Quem chega deve conseguir, **sem perguntar a ninguém**:

1. Instalar o ambiente e **rodar todos os testes** com os comandos do `README`/`CONTRIBUINDO`.
2. **Subir o sistema** localmente (ou saber exatamente por que não dá e como obter acesso).
3. Achar a **tela, rota ou pacote** de uma história qualquer a partir da spec e da `ARQUITETURA`.
4. Saber **o que não pode fazer**: dado real em teste, segredo no repositório, regras de produto inegociáveis, ações que dependem de autorização (deploy, produção).
5. Saber **onde registrar** uma decisão (ADR) e um bug difícil (`memoria-tecnica/`).

**Como verificar:** entregue o repositório (sem conversa) a uma pessoa ou agente que não participou e peça o roteiro acima; cada passo que travar vira correção de documento, não explicação oral.

## 4. Projeto herdado: ordem de trabalho

1. **Auditoria em modo leitura** (ver [`docs/security/`](../security/README.md)): mapear sem mexer (tamanho de arquivos, duplicações, acoplamento entre módulos, convenções realmente seguidas, desvios das regras de ouro).
2. **Registrar os desvios** como ADRs (decisão consciente) ou pendências no ROADMAP (a corrigir).
3. **Documentar** (itens 1 e 2 acima) antes de reorganizar: o mapa ajuda a mexer com segurança.
4. **Reorganizar em passos pequenos**, cada um com os testes verdes antes e depois; mover arquivos e trocar de nome em commits separados de mudança de comportamento.
5. **Instalar os portões** ([`portoes-de-qualidade.md`](portoes-de-qualidade.md)) para a organização não se perder de novo.

## 5. Manter vivo

- O documento que **diverge do código está errado**: corrija no mesmo commit que mudou o código. A DoD já pede atualizar spec, ROADMAP, ADR ou segurança quando o contrato muda; vale também para `ARQUITETURA` e `BANCO-DE-DADOS`.
- Um link quebrado ou comando que não roda é defeito de documentação: o CI de links já pega os primeiros; o resto aparece na verificação de "primeira hora" a cada entrega.
