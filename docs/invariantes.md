# Invariantes em módulo de risco

Fonte única da regra. Skills e metodologia apontam para cá. Decisão e evidência:
[ADR 0008](architecture/adr/0008-invariantes-em-modulo-de-risco.md).

Invariante é uma regra que vale para **qualquer** entrada, não para um exemplo:
"uma consulta passada nunca gera multa", "o saldo nunca fica negativo".

## Quando se aplica

Módulo de risco: dinheiro, permissão, agenda ou estoque, máquina de estados,
prazo e penalidade. Landing page, conteúdo e CRUD simples não devem invariante.

## Fase 1 — escrever

- De 1 a 3 por módulo de risco, na spec, com ID (`INV-1`), em uma frase com
  "sempre", "nunca" ou "se, e só se".
- **Quem aprova é o humano.** A IA propõe; a regra é do negócio.
- Perguntas que costumam revelar uma:
  - O que nunca pode acontecer, venha a entrada de onde vier?
  - Qual relógio e qual fuso valem para "agora", "hoje" e "24 horas"?
  - Se a operação for recusada, o que já saiu (e-mail, cobrança, webhook)?
  - Se a ação for repetida ou vier fora de ordem, o que muda?
  - O valor é exato ou arredondado? Quem arredonda?

## Fase 3 — dar um dono

Escolha a primeira linha que servir:

| Dono | Quando | Exemplo |
| --- | --- | --- |
| Banco | O banco consegue garantir sozinho | `UNIQUE`, `CHECK`, `EXCLUDE` |
| Teste de propriedade | Regra calculada no código | Janela de prazo, desconto, transição de estado |
| Teste de integração | Depende de transação, concorrência ou serviço | Reserva simultânea, efeito após commit |

Regra que depende do banco é testada no **mesmo banco da produção** (por
exemplo, com Testcontainers), não com mock nem com banco em memória.

## Fase 4 — testar

1. A invariante vira teste no **Red**, com o ID no nome.
2. **O agente não afrouxa a invariante para o teste passar.** Mudar a regra é
   mudança de escopo: volta à Fase 1 (G5).
3. **Concentre o gerador perto dos limites.** Sorteio uniforme quase nunca cai
   numa faixa estreita, e o teste passa sem ter testado.
4. **Prove que o teste falha.** Quebre a regra de propósito, ou rode contra o
   código sem o conserto, e veja o vermelho antes de confiar no verde.
5. No **G4** do módulo de risco, rode teste de mutação na classe da regra e leia
   os trechos sem cobertura. É diagnóstico: não há nota mínima.

## Ferramentas

| Stack | Propriedade | Mutação |
| --- | --- | --- |
| Java | `jetCheck` | PIT |
| TypeScript | `fast-check` (ainda não usado pela Onda) | a definir |

**Não use `jqwik`:** desde a versão 1.10 ele proíbe uso por agentes de IA, e a
1.10.0 trazia uma [instrução oculta para o agente apagar testes e código](https://snyk.io/blog/protestware-open-source-maintainer-qwik-1-10-0-prompt-injection/).

## Prova formal

Fora do fluxo padrão. Só com ADR próprio, para um núcleo pequeno, estável e
crítico.
