# ADR 0007 - Padrão de código, documentação e passagem de projeto

## Estado

**Aceita** em 16/12/2026 pelo responsável pela metodologia. Preparada em 15/12/2026 como proposta. Revisada por uma segunda família de modelos (Gemini) em 15/12/2026; os achados que procederam foram incorporados (regra dos 12 meses, classificação de LTS do Node, portões, passagem de acessos, links).

Emenda (28/12/2026): o [ADR 0009](0009-regras-deterministicas-para-agentes.md) leva a regra de arquitetura ao núcleo dos portões.

## Contexto

O OndaDev cobre o **processo** (fases, risco, Definition of Done), a **segurança verificável**, a arquitetura (monólito modular e as 6 regras de ouro) e a continuidade entre agentes.
Não cobre: convenções de código por stack, política de comentários, documentos mínimos para que outra pessoa assuma o projeto, portões de qualidade do projeto derivado nem o ciclo de vida das versões.

A revisão de organização de um projeto de origem (dezembro/2026) mostrou o custo disso. Foi preciso, depois de pronto: reescrever um README que descrevia outro sistema, criar a documentação de arquitetura, banco e contribuição,
registrar oito decisões que fugiam das regras de ouro, mover um protótipo antigo que poluía a raiz, centralizar funções copiadas em 16 telas e escrever regras de arquitetura executáveis (que apontaram um acesso direto ao banco que ninguém havia notado).
E, na pesquisa de versões, descobriu-se que o framework escolhido no início já saíra do suporte aberto meses antes.

## Decisão

Adotar o diretório [`docs/padroes/`](../../padroes/README.md) como parte da metodologia, com cinco peças:

1. **Passagem de projeto:** documentos mínimos de todo repositório e o critério da "primeira hora".
2. **Comentários e documentação no código:** comentar o porquê; resumo por pacote; frase em todo tipo público.
3. **Portões de qualidade:** núcleo para qualquer equipe; regra de arquitetura, SBOM e atualização automática quando houver segunda pessoa ou risco alto.
4. **Ciclo de vida de versões:** verificação trimestral e a regra de não iniciar produção em versão que sai do suporte em menos de 12 meses.
5. **Templates** de `ARQUITETURA`, `CONTRIBUINDO` e quadro de versões.

Não altera as 6 fases, o cálculo de prazo, as classes de risco nem os 6 itens da Definition of Done. `docs/operacao-dia-a-dia.md` ganha **duas referências**: a passagem de projeto (para entregas que serão passadas a outra pessoa ou equipe) e a verificação trimestral de versões (para todo projeto em produção).

## Consequências

- Projetos novos nascem com a documentação de passagem; projetos herdados seguem a ordem "auditar em leitura, registrar desvios, documentar, reorganizar, instalar portões".
- Desvio das regras de ouro continua permitido, mas **exige ADR** com o motivo e o gatilho de reavaliação.
- Custo: mais documentos por projeto. Mitigação: núcleo enxuto para equipe de uma pessoa (README com comandos, spec, ROADMAP, ADRs, ARQUITETURA curta) e templates; CONTRIBUINDO, GLOSSARIO e acessos entram antes da passagem. Projeto de **risco alto** adota também os portões extras antes do primeiro dado real, mesmo sozinho.
- As datas de suporte em `ciclo-de-vida-de-versoes.md` são um retrato e envelhecem; o que vale é o procedimento de verificação, não a tabela.
- **Ainda não validado em CI do starter:** não há script que verifique a existência dos documentos mínimos num projeto derivado. Candidato a um próximo passo (extensão de `scripts/validate-agent-context.sh`).

## Alternativas consideradas

- **Deixar por projeto:** cada equipe reinventa e a lacuna só aparece na passagem. Rejeitada.
- **Um único documento longo:** difícil de manter e de citar. Rejeitada em favor de peças curtas por assunto.
- **Exigir tudo (SBOM, formatador, ArchUnit) desde o primeiro dia:** custo alto para equipe de uma pessoa. Rejeitada; adoção proporcional ao porte.
