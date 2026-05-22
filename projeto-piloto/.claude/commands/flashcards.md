---
description: Gera baralho de flashcards sobre um tópico, salvo em flashcards/ e indexado no cronograma
argument-hint: <tópico ou matéria>
---

# /flashcards $ARGUMENTS

Gera um baralho de **10 a 20 flashcards** (frente/verso) sobre `$ARGUMENTS`, baseado em prática recuperativa (active recall).

## Fluxo

1. **Contexto.** Leia em paralelo: `_memoria/curso.md`, `_memoria/preferencias.md`, `_memoria/progresso.md`, e — se existir — `materias/<materia>/notas.md` correspondente ao tópico. Use as fontes em `dados/` se elas tratarem do tópico.

2. **Calibragem.** Decida o nível pelo perfil do estudante (`_memoria/estudante.md` § Perfil):
   - Vestibulando: nível ensino médio profundo, com pegada de prova (ENEM/FUVEST).
   - Graduação/pós: nível universitário, vocabulário técnico apropriado.
   - Concurseiro: foco em literalidade da banca (se a banca está em `_memoria/curso.md`).
   - Autodidata: nível pedido explicitamente.

3. **Gerar.** Crie o baralho. Cada card:
   - **Frente:** uma pergunta direta (não "explique X"; prefira "qual hormônio...", "qual a diferença entre...", "complete: ...").
   - **Verso:** resposta curta + 1 linha de "por quê" / contexto.
   - **Tag:** matéria/subtópico, para filtragem futura.

   Misture os tipos:
   - ~40% conceito/definição
   - ~30% comparação ou diferença
   - ~20% aplicação/exemplo
   - ~10% causa-efeito ou mecanismo

4. **Salvar.** Em `flashcards/<materia>-<topico>-<YYYY-MM-DD>.md` no formato:

   ```markdown
   # Flashcards — <Tópico>

   **Matéria:** ...
   **Gerado em:** YYYY-MM-DD
   **Total:** N cards

   ---

   ## Card 1
   **Tag:** ...
   **Frente:** ...
   **Verso:** ...

   ## Card 2
   ...
   ```

   E em paralelo (JSON para reutilização por widgets):
   `flashcards/<materia>-<topico>-<YYYY-MM-DD>.json` com `[{id, front, back, tag, next_review}]`.

5. **Cronograma.** Acrescente entrada em `cronograma/plano.md`:
   ```
   - <data+1d> — revisão 1: <topico> (baralho gerado hoje)
   ```

6. **Progresso.** Acrescente em `_memoria/progresso.md § Sessões`:
   ```
   > YYYY-MM-DD — /flashcards: <tópico>, N cards gerados
   ```

7. **Visualização (opcional, perguntar via AskUserQuestion).** Se o estudante quiser, gere também `visualizacoes/flashcards-<topico>.html` — widget HTML auto-contido com flip card, navegação por teclado (←/→/espaço), e contador de "sabia/não sabia" que dá pra exportar para o cronograma.

## Regras

- Nunca invente fatos. Se há dúvida sobre um número/data/mecanismo, marque o card com `[VERIFICAR]` e cite onde checar.
- Não gere card cuja resposta seja "depende" ou "veja a página X" — flashcards são para fatos discretos.
- Não duplique cards sobre o mesmo conceito.
- Ao fim, liste: `✓ Atualizado: flashcards/<arquivo>, cronograma/plano.md, _memoria/progresso.md`.
