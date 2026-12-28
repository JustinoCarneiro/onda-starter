# Código que guia o agente

O agente copia o que encontra. O caminho certo precisa ser o mais fácil de
seguir, e o errado não deve estar disponível para cópia
([ADR 0009](../architecture/adr/0009-regras-deterministicas-para-agentes.md)).

## 1. Estado inválido não compila

Quando um valor só faz sentido em certas combinações, o tipo diz quais são.

| Evite | Prefira |
| --- | --- |
| `{ pago: boolean; dataPagamento?: Date }` | União discriminada (TypeScript) ou `sealed interface` com `record` (Java) |
| `string` para status, papel ou moeda | União de literais ou `enum` |
| Vários `number` e `string` soltos para ids | Tipo próprio por id, onde a troca causaria dano |
| Validar o mesmo dado em cada camada | Validar na entrada e passar adiante o tipo já validado |

Vale primeiro onde há máquina de estados, dinheiro e permissão. Não reescreva
código antigo só por isto.

## 2. Módulo com interface pequena

Cada módulo expõe poucas funções ou um serviço, e esconde o resto. Os demais só
importam a interface. Quem garante é a regra de arquitetura do
[portão](portoes-de-qualidade.md), não o texto.

## 3. Apague o que foi substituído

- A entrega que substitui uma função, rota, componente ou API **remove a versão
  antiga** no mesmo PR.
- Se não der para remover (cliente externo ainda usa), marque como obsoleta no
  código, aponte a substituta e crie o item no `ROADMAP.md` com o gatilho.
- Protótipo, experimento e código comentado saem do repositório; o Git guarda.
- Em TypeScript, o `knip` aponta arquivos, exportações e dependências sem uso.
  Confirme o apontado antes de apagar: carga dinâmica e referência por texto
  podem parecer código morto.
