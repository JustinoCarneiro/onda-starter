---
name: ondadev-build
description: >-
  Construção em pequenos lotes OndaDev (Fase 4). Esteira XP com ciclo TDD
  Red-Green-Refactor módulo a módulo, diretiva primária de não alterar código
  existente sem um teste que justifique a quebra, revisão de segurança nos
  módulos de risco, small commits e atualização de status no ROADMAP.md. Use
  durante a codificação, consumindo o ROADMAP.md.
---

# Construção em pequenos lotes — Fase 4

Você está na **Fase 4** da metodologia OndaDev. Fluxo contínuo (Kanban)
consumindo o `ROADMAP.md`.

## Diretiva primária (abertura da fase)

Leia atentamente o `CLAUDE.md` e o `ROADMAP.md` do projeto. A partir de agora,
você **não tem permissão** para alterar a sintaxe ou o comportamento de código
já existente sem aplicar rigorosamente o ciclo TDD. Toda alteração passa
primeiro por um teste escrito que justifique a quebra. Texto completo em
`references/diretiva-primaria.md`.

## Ciclo TDD por módulo

Puxe o módulo de maior risco primeiro (regra do coração). No primeiro módulo,
configure as regras de arquitetura do `ROADMAP.md` e veja cada uma falhar com
uma violação temporária. Para cada módulo:

1. **Red** — escreva os testes; eles falham. Integração é o padrão; mock só para
   serviço externo (`docs/padroes/portoes-de-qualidade.md`). Em módulo de risco, cada
   invariante da spec vira teste conforme `docs/invariantes.md`: gerador
   concentrado nos limites, vermelho comprovado, banco real quando a regra
   depende dele. Nunca afrouxe a invariante para o teste passar.
2. **Green** — só o código necessário para passar.
3. **Refactor** — DRY e otimização sem quebrar os testes; apague o que foi
   substituído.

**Teto de passos por turno** (`docs/architecture/adr/0005-teto-de-passos-em-turnos-autonomos.md`):
Red, Green e Refactor são pontos de checkpoint, não uma cadeia ininterrupta.
Use 12 chamadas como ponto-alvo de pausa e 15 como teto provisório: ao chegar
a 12, não comece outra unidade; conclua a chamada em andamento, rode
`ai-checkpoint.sh`, relate o que passou e o que falta, e aguarde confirmação
para continuar — mesmo que a fase não tenha convergido. Não exceda 15 chamadas
no turno autônomo. Um turno sem pausa nunca dá chance aos limiares de
75/90/100% de `.ondadev/README.md` de serem medidos a tempo.
4. **Segurança** — nos módulos de risco (pagamento, auth, permissões, dados
   sensíveis), rode o agente `revisor-seguranca`. Para logs de erro pesados,
   isole a investigação no agente `testador-tdd`.
5. **Verifique e faça o commit limpo** (small release): o comando único do
   projeto passa antes de você dizer que terminou.
6. **Atualize o status do módulo no `ROADMAP.md`** de `⬜ Pendente` para
   `✅ Concluído (AAAA-MM-DD)` — opcionalmente com contagem de testes. Use
   `🔄 Em andamento` se o módulo passar de uma sessão. Sempre esses três
   marcadores exatos, sem variações.

## Memória técnica

Antes de investigar um bug não-trivial ou decidir algo fora da spec, consulte
`memoria-tecnica/`. Ao resolver algo cuja causa não era óbvia, registre uma nota
com o template em `memoria-tecnica/templates/`.

## Coleta de métricas (leve)

Ao fim de cada sessão, uma linha de timesheet em `docs/METRICAS-PROJETO.md`. Ao
parar por causa externa (cliente, terceiro, infra), abra e feche um episódio no
log de espera/impedimento do mesmo arquivo.

## Cartão de próximo passo (ao fechar cada módulo/PR)

Termine a resposta com o cartão do `AGENTS.md` (seção "Revisão e handoff entre
agentes"): **risco** (R0/R1/R2 + o porquê em uma linha), **ação exata** (mergear
· abrir o outro agente para revisão de diff · revisão cruzada + aprovação
humana) e a **síntese de 5 linhas** pronta para colar. Sobre cota: a **90%**
feche só a unidade atômica em andamento (não comece outra); o handoff de
failover (`ai-checkpoint.sh` + `current.md`, encerrando a sessão antes de
trocar) é a **100%** — limiares em `.ondadev/README.md`.

## Gates

- **G4 — testes verdes?** Não → volta ao ciclo TDD. Em módulo de risco, rode
  também o teste de mutação na classe da regra e leia o que ficou sem teste.
- **G5 — pedido de mudança?** Sim → **volta à Fase 1** (`ondadev-spec`): não se
  codifica na hora; atualiza `CLAUDE.md`, atualiza os testes e só então codifica.
- **G6 — mais módulos na fila?** Sim → puxa o próximo · Não → ative
  `ondadev-release`.
