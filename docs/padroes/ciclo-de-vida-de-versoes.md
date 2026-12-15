# Ciclo de vida de versões

Framework, runtime, JDK e banco **saem do suporte**. Depois disso as correções de segurança deixam de ser gratuitas ou deixam de existir. Quem lida com dado pessoal (e todo projeto Onda lida) não pode descobrir isso depois do deploy.

## 1. A regra

> **Não iniciar produção, nem aceitar um projeto para manutenção, em versão que sai do suporte em menos de 12 meses.**
> Versão **que já saiu do suporte** é item de segurança de prioridade alta no ROADMAP, com dono e prazo.

Preferir sempre **LTS**. Versão "Current"/não-LTS (Node ímpar, JDK intermediário) não vai para produção.

## 2. Verificação trimestral (15 minutos)

No primeiro mês de cada trimestre, e **sempre antes de fechar a Fase 5**:

1. Para cada tecnologia do projeto, anotar a **versão em uso**, a **última correção disponível** da mesma linha e a **data de fim de suporte** (fonte abaixo).
2. Comparar com a regra da seção 1 e marcar: `ok`, `atenção` (< 12 meses) ou `vencida`.
3. Registrar o quadro no `ROADMAP.md` (seção "Versões e suporte", [template](templates/versoes.md)) e abrir item para tudo que não for `ok`.
4. Conferir se a **pilha inteira** acompanha: uma biblioteca pode exigir JDK ou Node mais novo que o resto (ver o exemplo na seção 4).

**Fontes** (confira na fonte oficial; use `endoflife.date` como atalho, não como prova):
- Spring Boot: `spring.io/projects/spring-boot` e `api.spring.io/projects/spring-boot/generations`
- Node.js: `nodejs.org/en/about/previous-releases`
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
| Node.js | 22 | 30/04/2027 |
| Node.js | 24 (LTS) | 30/04/2028 |
| PostgreSQL | 16 | 09/11/2028 |
| PostgreSQL | 18 | 14/11/2030 |
| PostgreSQL | 19 | lançada em 19/11/2026 (usar após ao menos um `.x` de correção) |

Estas datas mudam. Elas existem aqui como exemplo do formato do quadro e como alerta, **não como fonte**: a fonte é a página oficial do dia da verificação.

## 4. Lições do projeto de origem

- Um projeto começou em **Spring Boot 3.5** e só na revisão se viu que a linha já saíra do suporte aberto havia meses. A migração (starters renomeados, Jackson 3, Testcontainers 2) coube em uma sessão de trabalho **porque os testes eram bons** (321 no caso); sem eles seria arriscada.
- Uma biblioteca de relatório (OpenPDF 4) passou a exigir **Java 25**: a atualização de uma dependência arrastou o JDK, as imagens de contêiner e o CI. Por isso o passo 4 da verificação olha a pilha inteira.
- Atualização automática (Dependabot/Renovate) **propõe**, não decide: dos 13 PRs, quatro foram recusados de propósito (Node 26 e Java 27 não são LTS; tipos do Node devem acompanhar o runtime; um PR já estava atendido).
- Antes de existir dado real, trocar a versão do **banco** é barato; depois, exige janela e backup testado.

## 5. Como migrar com segurança

1. Estar na **última correção** da linha atual e eliminar os avisos de depreciação.
2. Criar um **ramo**; trocar as versões; compilar; rodar a suíte; corrigir por categoria (dependências → API → testes).
3. Provar na **pilha real** (contêineres), não só nos testes: o comportamento de serialização, cabeçalhos e volumes pode mudar sem teste que acuse.
4. Se uma mudança de padrão do framework alterar o **contrato da API**, preservar o contrato por configuração e registrar no ADR.
5. Registrar o resultado em um ADR (o que mudou, o que quebrou, o que sobrou).
