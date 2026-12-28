# Medir se uma skill ajuda

Texto de instrução custa contexto e só vale se mudar o resultado. Use este teste
ao criar uma skill ou acrescentar um bloco de instruções a ela ou ao
`AGENTS.md`; correção pontual não precisa
([ADR 0009](architecture/adr/0009-regras-deterministicas-para-agentes.md)).

## Como

1. Escolha de 3 a 5 tarefas reais já concluídas, de um repositório que possa ser
   usado para isso, com o critério de aceite e os testes de cada uma.
2. Para cada tarefa, parta do commit anterior à solução, em dois worktrees: um
   **com** a skill e outro **sem**.
3. Mesmo agente, modelo, esforço e pedido. Sessão nova em cada execução.
4. Anote o resultado:

| Tarefa | Com/sem | Passou nos testes? | Correções humanas | Tokens | Observação |
| --- | --- | --- | --- | --- | --- |
|  |  |  |  |  |  |

## Como decidir

- **Acerta mais ou exige menos correção:** fica.
- **Sem diferença visível:** repita em mais tarefas; se continuar igual, corte.
- **Piora, ou só encarece:** remova.
- Antes de manter uma regra em texto, veja se um lint ou script a garante.

Poucas tarefas dão indício, não prova: registre o resultado no PR como indício.
O teste gasta cota; não rode no meio de uma entrega.
