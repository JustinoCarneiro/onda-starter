# Portões de qualidade

Um portão é uma verificação **automática e determinística** que falha o build. O que não está num portão depende de disciplina e se perde. O starter já tem seus portões (`bash scripts/ci-report.sh`); este documento lista os do **projeto derivado**.

## 1. Núcleo (todo projeto, mesmo com uma pessoa só)

| Portão | O que impede | Exemplo de ferramenta |
| --- | --- | --- |
| Testes automatizados | Regressão | Runner da stack (JUnit, Vitest, pytest) |
| Tipos | Erro de contrato entre camadas | `tsc --noEmit`, compilador Java |
| Lint com regras de erro real | Bug silencioso (hooks fora de ordem, variável não usada) | ESLint flat config + `typescript-eslint` |
| Segredos | Credencial no repositório | gitleaks (já no starter) |
| Auditoria de dependência (produção) | Vulnerabilidade conhecida chegando ao usuário | `npm audit --omit=dev`, OWASP Dependency-Check |
| `.editorconfig` | Briga de formatação | EditorConfig |
| Um comando único de verificação | Esquecer um passo | `npm run verificar`, `mvn verify`, `make verificar` |

## 2. Quando houver segunda pessoa ou risco alto

| Portão | O que impede | Exemplo |
| --- | --- | --- |
| **Regra de arquitetura executável** | Erosão da estrutura (controller acessando banco, módulo dependendo do que não deve) | ArchUnit (Java), Spring Modulith `verify()`, `eslint-plugin-boundaries` / regra de limite entre áreas |
| Formatador/estilo imposto | Estilo divergente | Spotless/Checkstyle, Prettier |
| Acessibilidade em teste | Barreira para usuários | axe nos testes de tela |
| Atualização automática de dependência | Atraso de versões | Dependabot ou Renovate, agrupado por menor/patch |
| **SBOM** (lista de componentes) | Cadeia de suprimentos opaca (OWASP Top 10:2025, A03) | CycloneDX |
| Linter de migração de banco | Migração que trava tabela grande | Squawk (só vale com dado real) |
| Cobertura mínima **de caminhos críticos** | Regra de dinheiro/LGPD sem teste | JaCoCo/Vitest coverage por pacote, não global |

## 3. Regras

1. **Regra de arquitetura nasce com um teste que falha.** Escreva a regra, veja-a apontar uma violação real, corrija, só então ela passa. (No projeto de origem, a regra "controller não acessa banco" apontou um acesso direto ao banco que ninguém tinha notado.)
2. **Nada de portão que ninguém roda.** O mesmo comando local e do CI; comandos registrados no `AGENTS.md` do projeto derivado.
3. **Aviso não é portão.** Regra que só avisa e todos ignoram é removida ou promovida a erro; deixe poucos avisos conhecidos e anotados.
4. **Falha de ferramenta de desenvolvimento não é falha de produção:** reporte as duas coisas separadas (`npm audit` completo × `--omit=dev`) e trate as de dev na rotina de atualização.
5. **Pinar por versão principal nas Actions e imagens** e deixar o atualizador abrir PR; aceitar cada PR só com os portões verdes. Versões que **não** são LTS não entram em produção ([ciclo de vida](ciclo-de-vida-de-versoes.md)).

## 4. Registro no projeto derivado

No `AGENTS.md` do projeto, seção "Comandos verificados": os comandos exatos de cada portão e o que ele cobre. No `ROADMAP.md`: portões que **ainda não existem**, com o gatilho para adotar ("quando entrar a segunda pessoa", "antes do primeiro dado real").
