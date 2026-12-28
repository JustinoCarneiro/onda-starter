# Padrões de código, documentação e passagem de projeto

> Complementa o processo (fases, risco, DoD) e a segurança já definidos no OndaDev. Aqui está o que **faz outra pessoa conseguir assumir o código**:
> documentos mínimos, comentários, portões de qualidade e controle de versões. Origem: a revisão de organização de um projeto de origem (dezembro/2026),
> que precisou fazer à mão o que este diretório agora descreve. Estado: **aceita** ([ADR 0007](../architecture/adr/0007-padrao-de-codigo-e-passagem.md)).

## Quando se aplica

| Situação | O que fazer |
| --- | --- |
| Projeto **novo** | Siga estes padrões desde a Fase 3 (Blueprint): os documentos mínimos nascem junto com o código, não depois |
| Projeto **herdado** ou anterior a este padrão | Primeiro a auditoria em modo leitura ([`docs/security/`](../security/README.md)); só então reorganize, em passos pequenos, com os testes verdes |
| Projeto que **vai ser entregue ou passado** a outra pessoa ou equipe | Cumpra [passagem de projeto](passagem-de-projeto.md), inclusive o teste da "primeira hora", antes do fechamento da Fase 5. Entrega interna, sem troca de pessoas, não exige o teste, mas mantém os documentos do núcleo |

## O que há aqui

| Documento | Responde a |
| --- | --- |
| [`passagem-de-projeto.md`](passagem-de-projeto.md) | Quais documentos todo repositório precisa ter e o que a "primeira hora" de quem chega exige |
| [`comentarios-e-documentacao-no-codigo.md`](comentarios-e-documentacao-no-codigo.md) | O que comentar, o que não comentar e como documentar pacotes, classes, hooks e migrações |
| [`codigo-que-guia.md`](codigo-que-guia.md) | Como escrever o código para o agente acertar: tipos, interfaces de módulo e remoção do que foi substituído ([ADR 0009](../architecture/adr/0009-regras-deterministicas-para-agentes.md), proposta) |
| [`portoes-de-qualidade.md`](portoes-de-qualidade.md) | O que o CI verifica sozinho (testes, arquitetura, lint, dependências, segredos, SBOM) e como adotar por tamanho de equipe |
| [`ciclo-de-vida-de-versoes.md`](ciclo-de-vida-de-versoes.md) | Quando atualizar framework, runtime, JDK e banco; verificação trimestral e regra de 12 meses |
| Templates ([`ARQUITETURA`](templates/ARQUITETURA.md), [`CONTRIBUINDO`](templates/CONTRIBUINDO.md), [`acessos`](templates/acessos.md), [`runbook`](templates/runbook.md), [`versoes`](templates/versoes.md), [`pre-commit`](templates/pre-commit.sh)) | Esqueletos para copiar para o projeto derivado |

## Regras de uso

1. **Uma fonte por assunto.** O projeto derivado liga para o que já existe (spec, ROADMAP, ADRs); não copia texto.
2. **Desvio é permitido, desvio sem registro não.** Se o projeto foge de uma regra (das "6 regras de ouro", por exemplo), isso vira um ADR curto com o motivo e o gatilho de reavaliação.
3. **Proporcional ao porte e ao risco.** Equipe de uma pessoa com risco baixo ou médio adota o **núcleo** de cada documento. Projeto de **risco alto** (dado sensível, dinheiro, menores de idade) adota também os portões da lista "segunda pessoa ou risco alto" **antes do primeiro dado real**, mesmo sozinho. Cada documento marca o que é núcleo e o que é extra; `ciclo-de-vida-de-versoes.md` é inteiro núcleo.
4. **Comandos exatos moram no `AGENTS.md` do projeto derivado**, não aqui.
