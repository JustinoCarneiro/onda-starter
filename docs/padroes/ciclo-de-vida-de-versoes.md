# Ciclo de vida de versões

**Núcleo: vale para todo projeto em produção.** Framework, runtime, JDK e banco **saem do suporte**. Depois disso as correções de segurança deixam de ser gratuitas ou deixam de existir. Quem lida com dado pessoal (e todo projeto Onda lida) não pode descobrir isso depois do deploy.

## 1. As regras

**Definição:** "fim do suporte" é a data até a qual o mantenedor oficial publica correções de **segurança gratuitas** para aquela linha. Suporte comercial estendido e a data de fim do **serviço gerenciado de um provedor** (RDS, Cloud SQL etc.) são coisas diferentes: registre-as em linhas à parte do quadro, para dois responsáveis chegarem à mesma classificação.

**Regras** (da mais forte à mais flexível):
1. **Nunca iniciar produção em linha vencida nem em linha que vence em menos de 6 meses.**
2. **Linha que vence em menos de 12 meses:** só se for a **mais nova disponível** da tecnologia, com a migração **agendada no ROADMAP** (data e dono). Frameworks de ciclo curto, como o Spring Boot (~13 meses de suporte por linha), passam parte de cada ciclo nessa faixa: a regra não os proíbe, exige o plano. Para tecnologias de suporte longo (Node LTS, PostgreSQL) vale o corte de 12 meses simples.
3. **Preferir LTS.** "LTS" é uma **fase do calendário oficial**, não uma regra de número: no Node, uma versão par nasce em "Current" (abril) e só vira LTS em outubro; versões ímpares nunca viram. **Confira na fonte** (seção 2), não de memória. JDK: LTS a cada dois anos (21, 25, ...); intermediários não vão para produção.
4. **Projeto herdado:** pode ser aceito para manutenção mesmo em versão vencida ou prestes a vencer, **desde que** o aceite traga item de segurança de prioridade alta no ROADMAP com dono e prazo e um ADR com a decisão. Sem esse plano, não aceite.
5. **Válvula de escape:** se não der para cumprir (uma biblioteca crítica ainda não suporta a próxima LTS; a correção de segurança de uma dependência só sai para runtime não-LTS), registre um **ADR** com o motivo, a **mitigação compensatória** e uma **data-limite** de migração.

## 2. Verificação trimestral (15 minutos)

Tenha um **dono** e um **lembrete recorrente** no calendário: o Dependabot atualiza versões, mas não avisa que uma linha vai sair do suporte. Faça no primeiro mês de cada trimestre e **sempre antes de fechar a Fase 5**.

1. Para cada tecnologia, anote a **versão em uso**, a **última correção** da mesma linha e a **data de fim de suporte**. Inclua: framework, runtime, JDK, banco, **imagens base de contêiner** (Alpine, Debian, Temurin têm ciclo próprio), **bibliotecas críticas de segurança e web** (por exemplo Spring Security, React) e **runtimes de serviços gerenciados**.
2. Compare com as regras da seção 1 e marque: `ok`, `atenção` (< 12 meses) ou `vencida`.
3. Registre o quadro no `ROADMAP.md` (seção "Versões e suporte", [template](templates/versoes.md)).
4. **Prazos:** item em `atenção` ganha data no ROADMAP em até 30 dias; item `vencida` passa na frente de funcionalidade nova, salvo ADR de exceção (regra 5).
5. Confira se a **pilha inteira** acompanha: uma biblioteca pode exigir JDK ou Node mais novo que o resto (ver a seção 4).

**Fontes** (confira na fonte oficial; `endoflife.date` é atalho, não prova):
- Spring Boot: `spring.io/projects/spring-boot` e `api.spring.io/projects/spring-boot/generations`
- Node.js: `nodejs.org/en/about/previous-releases` (e `nodejs.org/dist/index.json`, campo `lts`)
- PostgreSQL: `postgresql.org/support/versioning/`
- JDK: calendário do fornecedor adotado (Temurin/OpenJDK)
- Demais: página de suporte do próprio projeto

## 3. Retrato de referência (15/12/2026) — **reverifique antes de usar**

| Tecnologia | Linha | Fim do suporte |
| --- | --- | --- |
| Spring Boot | 3.5 | 30/06/2026 (encerrado) |
| Spring Boot | 4.0 | 31/12/2026 |
| Spring Boot | 4.1 | 31/07/2027 |
| Spring Boot | 4.2 | 31/12/2027 |
| Node.js | 22 (LTS desde 29/10/2024) | 30/04/2027 |
| Node.js | 24 (LTS desde 28/10/2025) | 30/04/2028 |
| Node.js | 26 (LTS desde 28/10/2026) | 30/04/2029 |
| PostgreSQL | 16 | 09/11/2028 |
| PostgreSQL | 18 | 14/11/2030 |
| PostgreSQL | 19 | lançada em 19/11/2026 (usar após ao menos um `.x` de correção) |

Estas datas mudam. Elas existem aqui como exemplo do formato do quadro e como alerta, **não como fonte**: a fonte é a página oficial do dia da verificação.

## 4. Lições do projeto de origem

- Um projeto começou em **Spring Boot 3.5** e só na revisão se viu que a linha já saíra do suporte aberto havia meses. A migração (starters renomeados, Jackson 3, Testcontainers 2) coube em uma sessão de trabalho **porque os testes eram bons** (321 no caso); sem eles seria arriscada.
- Uma biblioteca de relatório (OpenPDF 4) passou a exigir **Java 25**: a atualização de uma dependência arrastou o JDK, as imagens de contêiner e o CI. Por isso o passo 5 da verificação olha a pilha inteira.
- Atualização automática (Dependabot/Renovate) **propõe**, não decide: dos 13 PRs, quatro foram fechados sem integrar. Três por motivo que se sustenta (Java 27 não é LTS; os tipos do Node devem acompanhar o runtime; um PR já estava atendido). **O quarto foi fechado por um erro: classificou-se o Node 26 como "não LTS", mas ele virou LTS em 28/10/2026.** O erro veio de aplicar de memória a regra "par/ímpar"; a revisão cruzada o apontou. Moral: **classificação de LTS se confere na fonte, com a data do dia**, e o motivo de uma recusa deve ser verificável.
- Antes de existir dado real, trocar a versão do **banco** é barato; depois, exige janela e backup testado.

## 5. Como migrar com segurança

1. Estar na **última correção** da linha atual e eliminar os avisos de depreciação.
2. Criar um **ramo**; trocar as versões; compilar; rodar a suíte; corrigir por categoria (dependências → API → testes).
3. Provar na **pilha real** (contêineres), não só nos testes: o comportamento de serialização, cabeçalhos e volumes pode mudar sem teste que acuse.
4. **Antes de produção:** ensaiar a **restauração do backup** e ter um **plano de rollback**. Upgrade *major* de banco não volta com um simples downgrade de imagem: o caminho é restaurar o backup. Compare o desempenho das consultas mais pesadas (`EXPLAIN`) com volume realista, pois um plano de execução pode regredir mesmo com os testes verdes.
5. Se uma mudança de padrão do framework alterar o **contrato da API**, preservar o contrato por configuração e registrar no ADR.
6. **ADR** quando a migração mudar contrato, arquitetura ou exigir desvio das regras; migração de rotina (mesmo contrato) fica no PR, no `CHANGELOG` e no quadro de versões.
