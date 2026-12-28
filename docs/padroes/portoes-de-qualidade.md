# Portões de qualidade

Um portão é uma verificação **automática e repetível** que falha o build. O que não está num portão depende de disciplina e se perde. O starter já tem seus portões (`bash scripts/ci-report.sh`); este documento lista os do **projeto derivado**.

## 1. Núcleo (todo projeto, mesmo com uma pessoa só)

| Portão | O que impede | Exemplo de ferramenta |
| --- | --- | --- |
| Testes automatizados | Regressão | Runner da stack (JUnit, Vitest, pytest) |
| Tipos | Erro de contrato entre camadas | `tsc --noEmit`, compilador Java |
| Lint com regras de erro real | Bug silencioso (variável não usada, uso indevido de `any`, **hooks do React fora de ordem**) | ESLint flat config + `typescript-eslint` **+ `eslint-plugin-react-hooks`** (a ordem dos hooks não é verificada pelo `typescript-eslint`) |
| Segredos | Credencial no repositório | gitleaks (já no starter) |
| **Regra de arquitetura executável** (2 ou 3 regras) | Agente copiando um atalho entre camadas ou módulos | **ArchUnit** (Java), `eslint-plugin-boundaries` (TypeScript), `import-linter` (Python) |
| Código sem uso (TypeScript) | Agente copiando código morto | `knip`, com os pontos de entrada configurados |
| Auditoria de dependências | Vulnerabilidade conhecida chegando ao usuário | `npm audit --omit=dev --audit-level=high`, OSV-Scanner (ver nota 1) |
| Atualização automática de dependências | Atraso de versões | Dependabot ou Renovate, que **propõem** PRs; quem decide é a revisão (ver [ciclo de vida](ciclo-de-vida-de-versoes.md)) |
| Um comando único de verificação | Esquecer um passo | `npm run verificar`, `mvn verify`, `make verificar` |

`.editorconfig` ajuda o editor, mas **não falha o build sozinho**; só vira portão com um verificador (por exemplo `editorconfig-checker`) ou com o formatador em modo `check`.

## 2. Quando houver segunda pessoa **ou risco alto** (dado sensível, dinheiro, menores)

Projeto de risco alto adota esta lista **antes do primeiro dado real**, mesmo sozinho.

| Portão | O que impede | Exemplo |
| --- | --- | --- |
| Cobertura completa de arquitetura | Erosão da estrutura | Todas as camadas e módulos, além das 2 ou 3 regras do núcleo. Spring Modulith `verify()` só confere **fronteiras entre módulos** e ciclos, **não** camadas dentro de um módulo |
| Formatador/estilo imposto | Estilo divergente | Spotless/Checkstyle, Prettier |
| Acessibilidade | Barreira para usuários | axe nos testes de tela **mais** uma medição em navegador real (o `jsdom` não calcula contraste nem layout): Lighthouse ou Playwright com axe |
| **SBOM e política de licenças** | Cadeia de suprimentos opaca (OWASP Top 10:2025, A03); licença incompatível (AGPL/SSPL) | CycloneDX gera a lista; **falhar o build exige um avaliador** de vulnerabilidade/licença (Dependency-Track, Trivy, Grype) |
| Linter de migração de banco | Migração que trava tabela grande | Squawk (**só PostgreSQL**); gatilho: dado real em produção; configure para olhar só as migrações novas |
| Cobertura mínima **de caminhos críticos** | Regra de dinheiro/LGPD sem teste | JaCoCo/Vitest coverage por pacote, não global |
| Dependency-Check (opcional) | Vulnerabilidade em Java | OWASP Dependency-Check: pesado, pede chave da API do NVD, gera falso positivo sem arquivo de supressão; só se o OSV-Scanner não bastar |

## 3. Quando rodar

| Momento | O que roda | Quem garante |
| --- | --- | --- |
| Antes de o agente dizer que terminou | Comando único de verificação | `AGENTS.md` e `ondadev-build` |
| Antes do commit | O mesmo comando | Hook ([template](templates/pre-commit.sh)) |
| No PR | O mesmo comando e o que for lento (E2E) | CI |

O comando único reúne o que é **determinístico e roda sem rede**. O que consulta base viva (auditoria de dependências) e o que ficar lento demais para o hook (integração, E2E) vai para o CI, que roda o comando único **e mais** essas etapas. Melhor isso do que desligar o hook.

## 4. Que teste escrever

| Alvo | Teste |
| --- | --- |
| Regra de negócio, endpoint, acesso a dados | **Integração**, no mesmo banco da produção. É o padrão |
| Serviço externo (pagamento, e-mail, API de terceiro) | Mock ou sandbox, **só nessa fronteira** |
| Cálculo puro | Unitário; em módulo de risco, [propriedade e mutação](../invariantes.md) |
| Fluxo crítico (login, pagamento, o principal do produto) | **E2E**, poucos |
| Entrada não confiável (webhook, upload, importação, parser) | Entradas malformadas e aleatórias (fuzzing), com a ferramenta de propriedade |

## 5. Regras

1. **Prove que a regra de arquitetura dispara.** Em código existente, escreva a regra e veja-a apontar uma violação real (no projeto de origem, "controller não acessa banco" apontou um acesso que ninguém tinha notado). Em **projeto novo**, sem violação real, crie uma **violação sintética temporária**, com o mesmo estilo de import do projeto (inclusive atalhos como `@/`), veja a regra falhar e remova-a.
   Teste também as **outras formas de chegar ao mesmo lugar**. No ESLint, `no-restricted-imports` não vê `import()` dinâmico: proíba com `no-restricted-syntax` (seletor `ImportExpression[source.value='pacote']`; subcaminhos pedem expressão regular). Esse seletor só pega texto entre aspas: acrescente `ImportExpression > :not(Literal).source` para barrar `import()` com template ou variável. Regra de import também não vê chamada por endereço (`fetch` direto a uma API): se ela importa, proíba o endereço fora do módulo dono e registre o que continua descoberto.
2. **Nada de portão que ninguém roda.** O comando único é o mesmo no hook e no CI (o CI pode acrescentar etapas); comandos registrados no `README.md` e no `AGENTS.md` do projeto derivado.
3. **Aviso não é portão.** Regra que só avisa e todos ignoram é removida ou promovida a erro; deixe poucos avisos conhecidos e anotados.
4. **Falha de ferramenta de desenvolvimento não é falha de produção:** reporte as duas coisas separadas (`npm audit` completo × `--omit=dev`) e trate as de dev na rotina de atualização.
5. **Versões fixadas em Actions e imagens.** Tag de versão principal (`@v4`, `node:24`) é **mutável**: se o mantenedor ou o repositório for comprometido, a tag passa a apontar para código malicioso sem abrir PR algum. Por isso: Actions **de terceiros** por **SHA completo do commit** (com a versão num comentário; o Dependabot atualiza assim mesmo); `actions/*` oficiais e imagens oficiais podem usar a versão principal, com o atualizador abrindo os PRs; em risco alto, imagens de produção por **digest** (`@sha256:...`). Aceite cada PR só com os portões verdes. Versões que **não** são LTS não entram em produção ([ciclo de vida](ciclo-de-vida-de-versoes.md)).

**Regra que virou portão sai do texto.** Quando um lint, tipo ou script passa a garantir uma instrução do `AGENTS.md` ou de uma skill, apague a frase e deixe só o comando.

**Nota 1 — auditoria não é determinística:** ela consulta bases vivas, então o mesmo commit pode passar hoje e falhar amanhã. É intencional: use um limiar (`--audit-level=high`) e trate a falha como item da rotina de atualização, não como defeito do commit. Atenção a dependências que ficam em `devDependencies` mas **vão para o bundle** (comum em React/Vite): `--omit=dev` pode escondê-las; confira o que entra no bundle.

## 6. Registro no projeto derivado

No `README.md` e no `AGENTS.md` do projeto, seção "Comandos verificados": os comandos exatos de cada portão e o que ele cobre. No `ROADMAP.md`: portões que **ainda não existem**, com o gatilho para adotar ("quando entrar a segunda pessoa", "antes do primeiro dado real").
