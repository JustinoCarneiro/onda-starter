# 0009 — Regras determinísticas para código escrito por agentes

## Contexto

Na OndaDev quem escreve a maior parte do código é um agente, que copia o padrão
que encontra no repositório e só obedece com certeza ao que falha o build. Em
dez/2026 comparamos a metodologia com quatro conselhos para "fábricas de
software" com agentes (atribuídos a Mihail Eric, lidos num resumo de terceiros):
facilitar o caminho certo, usar regras determinísticas, testar o comportamento
real e usar skills e `AGENTS.md` com moderação e medição.

Lacunas encontradas:

- a Fase 4 mandava escrever testes "com mocks", em choque com
  [`docs/invariantes.md`](../../invariantes.md), que exige banco real;
- a regra de arquitetura executável só valia com segunda pessoa ou risco alto;
- o padrão pedia um comando único de verificação, sem dizer quando rodá-lo;
- nada tratava de estados inválidos, código morto ou API substituída;
- nenhuma skill tinha medição de efeito.

Um [estudo sobre `AGENTS.md`](https://arxiv.org/abs/2602.11988) (repositórios
Python) relata que arquivos de contexto não melhoraram o sucesso das tarefas e
encareceram a execução, e recomenda mantê-los no mínimo.

## Decisão

1. Teste de regra de negócio é, por padrão, de integração. Mock só para serviço
   externo. E2E só nos fluxos críticos. Fuzzing só em entrada não confiável.
2. A regra de arquitetura executável passa ao **núcleo** dos portões (emenda ao
   [ADR 0007](0007-padrao-de-codigo-e-passagem.md)): 2 ou 3 regras de limite de
   importação, definidas no Blueprint. Em TypeScript, o `knip` também entra no
   núcleo.
3. O comando único de verificação roda antes de o agente dar a tarefa por
   pronta, e antes do commit por hook.
4. Os padrões passam a cobrir [o código que guia o agente](../../padroes/codigo-que-guia.md):
   estados inválidos que não compilam, interfaces pequenas e remoção do que foi
   substituído.
5. Regra que passa a ser garantida por ferramenta sai do texto de `AGENTS.md` e
   das skills.
6. Skill nova, ou bloco novo de instruções, é [medida](../../medir-skills.md) com
   e sem ele. Correção pontual não precisa.

## Consequências

- Projeto pequeno ganha um portão a mais e um hook para configurar.
- O hook pode ser pulado (`--no-verify`); a garantia continua sendo o CI.
- A medição de skills gasta cota. Ainda não foi feita nenhuma.
- Nada disto foi testado em projeto derivado. **Gatilho de revisão:** no
  fechamento dos dois próximos projetos, verificar se as regras de arquitetura
  apontaram algo real e se o hook foi mantido ligado.

## Alternativas consideradas

- **Trocar testes unitários por E2E:** rejeitada; a suíte fica lenta e o agente
  perde o retorno rápido.
- **Benchmark formal das skills:** rejeitada; custo alto para uma pessoa.
- **Hook específico de um agente:** rejeitada; o hook do Git vale para todos.

## Estado

**Aceita** em 28/12/2026 pelo responsável pela metodologia.
