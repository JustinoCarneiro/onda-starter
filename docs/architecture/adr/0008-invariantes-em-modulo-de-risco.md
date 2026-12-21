# 0008 — Invariantes em módulo de risco

## Contexto

O ciclo TDD da Fase 4 testa exemplos: um caso positivo e um negativo por
critério. Quando a mesma IA escreve o código e os exemplos, o caso esquecido num
tende a faltar no outro.

Em dez/2026 avaliamos a previsão de que provas formais substituiriam testes
unitários. As provas com IA avançaram, mas uma única prova ainda pode consumir
[centenas de milhões de tokens](https://www.anthropic.com/research/formal-verification)
e não diz se a regra escrita é a certa. Não achamos caminho prático para a nossa
stack. O teste de propriedade aproveita a mesma ideia a custo baixo: no
[Cedar, da AWS](https://arxiv.org/abs/2407.01688), as provas acharam 4 bugs, e os
testes aleatórios e de propriedade, 21.

O piloto (21/12/2026) foi num módulo de agendamento Java com 235 testes verdes:

- 4 invariantes revelaram 3 bugs que a suíte não pegava;
- dois bugs antigos, devolvidos ao código, também foram pegos;
- a primeira versão de um teste passou com o bug presente, porque o gerador
  sorteava de forma uniforme;
- a nota de mutação quase não mudou (73 para 75 de 120), mas o relatório mostrou
  três regras sem teste algum.

## Decisão

1. Módulo de risco tem de 1 a 3 invariantes na spec, aprovadas pelo humano.
2. Cada invariante tem um dono na Fase 3: banco, teste de propriedade ou teste
   de integração.
3. A invariante vira teste no Red e só muda voltando à Fase 1.
4. Teste de mutação entra no G4 do módulo de risco como diagnóstico, sem nota
   mínima.
5. Prova formal fica fora do fluxo padrão e exige ADR próprio.

O procedimento fica em [`docs/invariantes.md`](../../invariantes.md).

## Consequências

- Mais trabalho na Fase 1 dos módulos de risco. O tempo humano não foi medido no
  piloto; registrar no timesheet dos próximos dois.
- A evidência é de um módulo só, numa stack só, e quem escreveu os testes já
  conhecia os bugs antigos.
- **Gatilho de revisão:** se os dois próximos módulos de risco não revelarem nada
  útil, esta decisão volta à mesa.

## Alternativas consideradas

- **Prova formal:** rejeitada por custo e falta de ferramenta prática na stack.
- **Invariantes em todo módulo:** rejeitada; não se paga em CRUD e landing page.
- **Nota mínima de mutação:** rejeitada; incentiva teste feito para a nota.

## Estado

Proposta — 2026-12-21.
