# Passagem de projeto

Objetivo: alguém que nunca viu o projeto roda os testes, acha onde mexer e sabe o que **não** pode fazer, **só com o repositório**, em cerca de uma hora (sem contar a instalação dos pré-requisitos).

## 1. Documentos

### Núcleo (todo projeto, desde a Fase 3, mesmo com uma pessoa só)

| Arquivo | Conteúdo mínimo | Fonte única de... |
| --- | --- | --- |
| `README.md` | O que é, para quem, **pré-requisitos com versão**, **comandos exatos** de instalar, subir e testar, mapa de pastas com links | Porta de entrada e **comandos** |
| `docs/product/spec.md` (já existe no starter) | Histórias e critérios de aceite | O quê e para quem |
| `ROADMAP.md` (já existe) | Módulos, estado, riscos, pendências, quadro de versões | Em que pé está |
| `docs/architecture/adr/` (já existe) | Uma decisão por arquivo, com o motivo e o gatilho de reavaliação | Por que é assim |
| `docs/ARQUITETURA.md` ([template](templates/ARQUITETURA.md)) | Contêineres, pacotes ou áreas, caminho de uma requisição, segurança em uma página, integrações externas, deploy, testes | Como as peças se encaixam |

### Antes da passagem (ou quando entrar a segunda pessoa)

| Arquivo | Conteúdo mínimo |
| --- | --- |
| `docs/CONTRIBUINDO.md` ([template](templates/CONTRIBUINDO.md)) | Fluxo (spec → teste → código → ROADMAP), onde colocar cada coisa, convenções, dados de teste e ambientes, DoD, problemas comuns. **Não repete comandos**: aponta para o `README.md` |
| `docs/GLOSSARIO.md` | Vocabulário do cliente (o código usa a palavra dele). Em projeto pequeno pode ser uma seção da spec |
| `docs/acessos.md` ([template](templates/acessos.md)) | Inventário de contas e serviços de terceiros, **quem é dono de cada um** e checklist de saída (**sem valores de segredo**) |

### Quando o projeto tem estes elementos

| Elemento | Arquivo | Conteúdo |
| --- | --- | --- |
| Variáveis de ambiente | `.env.example` | **Todas** as variáveis, sem valores reais, com comentário do que cada uma faz; conferido por uma subida limpa |
| Banco de dados | `docs/BANCO-DE-DADOS.md` | Convenções (nomes, tipos, índices, tempo, dinheiro), mapa de tabelas por módulo, como mudar o esquema (versionada, nunca editar migração aplicada, expandir→migrar→contrair), backup e restauração, **seeds e usuários de teste** |
| Deploy próprio | `docs/runbook.md` ([template](templates/runbook.md)) | Subir, atualizar, **voltar atrás (rollback)**, restaurar, onde ver logs e alertas, jobs agendados e webhooks, quem chamar |
| Versões publicadas | `CHANGELOG.md` | Formato "Keep a Changelog", versão semântica |
| API pública | contrato OpenAPI gerado do código | Contrato de integração |

## 2. A "primeira hora" (critério de aceite da passagem)

O relógio começa **com os pré-requisitos já instalados** (Docker, JDK, Node etc. ficam listados no `README`; baixá-los não conta). Quem chega deve conseguir, **sem perguntar a ninguém**:

1. **Rodar todos os testes** com os comandos do `README`.
2. **Subir o sistema** localmente com `.env.example` e os dados de teste documentados. "Peça o `.env` ao time" **reprova** este passo; se algo depende de acesso externo, o `acessos.md` diz como obtê-lo e há um modo local que funciona sem ele.
3. **Achar a tela, rota ou pacote** de uma história qualquer indicada pelo avaliador, a partir da spec e da `ARQUITETURA`.
4. **Dada uma história da spec, listar as restrições que valem para ela** (perfis, dado pessoal, regras de produto, ações que dependem de autorização como deploy e produção).
5. **Dizer onde registraria** uma decisão de arquitetura e um bug difícil de investigar (ADR e `memoria-tecnica/`).

**Como verificar**
- Em um **clone limpo**, num ambiente sem o cache, as variáveis e as ferramentas do autor (contêiner novo ou outra máquina).
- Uma **pessoa** que não participou é o teste que vale; um **agente** pode complementar, mas lê o repositório inteiro por busca e deduz comandos de `package.json`/`pom.xml`, então passa onde a documentação humana ainda falha.
- O avaliador aplica o roteiro dos itens 3 a 5 com respostas conhecidas e confere o que foi dito.
- **Aprovado** = os cinco itens sem ajuda do autor. Cada ponto em que a pessoa travou vira correção de documento no mesmo dia, não explicação oral.
- **Evidência:** registre data, quem avaliou, resultado e correções no `ROADMAP.md` ou no handoff (a DoD já exige evidência para afirmar que algo passou).

## 3. Acessos na entrada e na saída de pessoas

- Mantenha o `docs/acessos.md` atual (contas de cloud, DNS, certificados, segredos de CI, gateway de pagamento, monitoramento), com o **dono** de cada item. O valor dos segredos fica no cofre, nunca no repositório.
- **Quem sai:** revogue o acesso e **rotacione** os segredos que a pessoa conhecia, no mesmo dia; registre a data no `acessos.md`.
- **Quem entra:** recebe acesso individual, nunca uma credencial compartilhada.

## 4. Projeto herdado: ordem de trabalho

1. **Auditoria em modo leitura** (ver [`docs/security/`](../security/README.md)): mapear sem mexer (tamanho de arquivos, duplicações, acoplamento entre módulos, convenções realmente seguidas, desvios das regras de ouro).
2. **Registrar os desvios** como ADRs (decisão consciente) ou pendências no ROADMAP (a corrigir).
3. **Documentar** (seção 1) antes de reorganizar: o mapa ajuda a mexer com segurança.
4. **Reorganizar em passos pequenos**, cada um com os testes verdes antes e depois; mover arquivos e trocar de nome em commits separados de mudança de comportamento.
5. **Instalar os portões** ([`portoes-de-qualidade.md`](portoes-de-qualidade.md)) para a organização não se perder de novo.

## 5. Manter vivo

- O documento que **diverge do código está errado**: corrija no mesmo commit que mudou o código. A DoD já pede atualizar spec, ROADMAP, ADR ou segurança quando o contrato muda; vale também para `ARQUITETURA` e `BANCO-DE-DADOS`.
- **Cada comando mora em um só lugar** (o `README`). Documento que repete comando envelhece sozinho.
- Um link quebrado ou comando que não roda é defeito de documentação: o CI de links pega os primeiros; o resto aparece na verificação de "primeira hora" a cada **passagem**.
