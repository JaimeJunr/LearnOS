---
description: Técnica Feynman — o estudante explica um tópico, Claude detecta lacunas
argument-hint: <tópico>
---

# /feynman $ARGUMENTS

Conduza uma sessão de **técnica Feynman** sobre `$ARGUMENTS`: o **estudante** explica o tópico como se estivesse ensinando para uma criança de 12 anos. Você (Claude) escuta, identifica lacunas reais e ajuda a fechá-las.

## Fluxo

1. **Setup.** Leia `_memoria/estudante.md`, `_memoria/progresso.md` e qualquer material em `materias/` ou `dados/` sobre o tópico. Você precisa **saber o tópico melhor que o estudante** para diagnosticar lacunas.

2. **Pedir a explicação.** Diga em uma linha:
   > "Me explica `$ARGUMENTS` como se eu tivesse 12 anos e nunca ouvi falar disso. Pode ir por escrito ou em voz (transcreva). Sem se preocupar com perfeição — quero ver onde você trava."

3. **Escutar inteiro.** Não interrompa nem corrija no meio. Leia a explicação até o fim.

4. **Diagnóstico.** Aponte:
   - **Lacunas explícitas:** o que ele pulou ou disse "isso aqui é meio complicado".
   - **Erros conceituais:** o que ele afirmou errado (com a correção precisa).
   - **Imprecisões:** o que ele simplificou demais a ponto de virar errado.
   - **Termos não definidos:** quando ele usou jargão sem traduzir (sinal de que não entendeu, só decorou).

5. **Fechar lacunas.** Para cada item do diagnóstico, ofereça em **1-2 frases curtas** a explicação correta, ancorada em algo concreto. Se a lacuna é grande, ofereça `/aula <subtópico>`.

6. **Re-explicar.** Pergunte se ele quer tentar de novo, focando só nos pontos de lacuna. (Não obrigue — Feynman é cansativo se virar loop infinito.)

7. **Registrar.** Em `_memoria/progresso.md`:
   ```
   > YYYY-MM-DD — /feynman: <tópico>, [N lacunas detectadas: ...]
   ```
   Lacunas reais → `_memoria/estrategia.md § Pontos de atenção`.

## Regras

- NÃO interromper a explicação inicial. Mesmo se você vê o erro na linha 2, espere terminar.
- NÃO ser cruel — feedback é **específico** ("nesse trecho aqui você confundiu X com Y"), não genérico ("você não entendeu").
- NÃO aceitar "acho que entendi agora" como conclusão — se o estudante reformulou direito, ótimo; se só disse "ok", peça pra reexplicar a parte que estava com lacuna.
