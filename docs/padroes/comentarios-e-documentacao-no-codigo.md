# Comentários e documentação no código

Regra de ouro: **o código diz o que faz; o comentário diz por quê.** Se o comentário só repete o nome do método, apague-o.

## 1. O que comentar

| Vale comentar | Exemplo | Não vale |
| --- | --- | --- |
| A **regra de negócio** e a história que a justifica | `/** H4.8: dois toques ao mesmo tempo, só o primeiro vence */` | `// incrementa o contador` |
| A **decisão** não óbvia e a alternativa descartada | "UPDATE condicional em vez de lock: evita fila de espera" | Reexplicar sintaxe da linguagem |
| A **armadilha** (ordem importa, fuso horário, idempotência, LGPD) | "Não logar o corpo: contém dado de menor" | Código comentado (apague; o Git guarda) |
| O **contrato** de erro e de efeito colateral | "Repetir a chave devolve a resposta original" | Histórico de quem mudou (é do Git) |

## 2. Camadas de documentação

1. **Pacote ou módulo:** um resumo por pacote/área (Java: `package-info.java`; TypeScript: comentário de topo no arquivo principal da área ou `README.md` curto). **Núcleo:** nos pacotes que têm regra que o nome não diz. **Antes da passagem:** em todos. Conteúdo: o que faz, tabelas que usa, **regras que não são óbvias** e a ligação com a `ARQUITETURA`.
2. **Tipo público com regra, armadilha ou contrato que o nome não diz** (serviço, controller, componente com regra, hook, função exportada): uma frase com a **história ou regra** que atende; sem ela, não passa na revisão. **DTO, `record` ou componente trivial e autoexplicativo dispensa** (um comentário genérico só para passar no lint viola a regra de ouro acima).
3. **Método ou função:** só quando houver armadilha, efeito colateral ou pré-condição que o nome não mostra.
4. **Migração de banco:** a primeira linha diz o módulo e a história (`-- M8 · pagamentos (H7.1 a H7.5)`); coluna de regra não óbvia ganha `comment on`.
5. **Teste:** o nome do teste é a documentação do comportamento (`liderNaoVeJovemDeOutraTribo`); comentário só para o *porquê* de um cenário esquisito.

## 3. Por linguagem

- **Java:** Javadoc. Referências com `{@code ...}` e `{@link ...}` (as chaves são obrigatórias no formato tradicional `/** */`). Com JDK 23 ou superior é permitido o formato Markdown (`///`, JEP 467), onde a referência é `` `código` `` e `[Tipo]`; use em código novo e **não misture** os dois formatos no mesmo arquivo. **Antes de exigir `///` por lint, confirme que a ferramenta na versão adotada o reconhece.**
- **TypeScript/React:** TSDoc (`/** ... */`) em hook, função exportada e componente com regra de negócio ou armadilha (idempotência, offline, LGPD). Props autoexplicativas dispensam comentário.
- **SQL:** `--` no cabeçalho da migração e `comment on` no banco; nada de comentário que repita o nome da coluna.
- **Shell/infra:** cabeçalho com uso, variáveis esperadas e o que o script **não** faz.

## 4. Marcadores

`TODO(nome, AAAA-MM-DD): o que e por quê` só com dono e data. Sem isso, vira item de ROADMAP ou é apagado.

## 5. Idioma

O do cliente para o domínio (nomes, mensagens ao usuário e comentários); termos técnicos consagrados ficam em inglês (`filter`, `service`). Decida uma vez, registre no `CONTRIBUINDO.md` e mantenha.

## 6. Como verificar

- **Núcleo (equipe de uma pessoa):** revisão do diff checa "tipo público novo tem frase?" e "comentário explica o porquê?".
- **Quando houver CI próprio:** exigir a presença do comentário por **lint** (formatadores como Spotless e Prettier não impõem comentário). Java: Checkstyle `MissingJavadocType`, com escopo e exclusões ajustados à regra do item 2 (DTO trivial fora). TypeScript: `eslint-plugin-jsdoc` (`jsdoc/require-jsdoc`); atenção: `eslint-plugin-tsdoc` só valida a **sintaxe** de blocos que já existem, não a presença. Links entre documentos: `check-markdown-links`.
