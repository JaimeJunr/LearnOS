---
description: Registra explicitamente o que foi estudado hoje em _memoria/progresso.md
argument-hint: <descrição livre do que foi estudado, opcional>
---

# /progresso $ARGUMENTS

Atualiza `_memoria/progresso.md` com a sessão de estudo atual.

## Fluxo

1. Se `$ARGUMENTS` foi passado, use como descrição. Se não, pergunte em uma frase: "O que você estudou hoje? (matéria, tópicos, exercícios feitos, dúvidas)".

2. Estruture a entrada no formato:
   ```
   > YYYY-MM-DD — sessão livre: <descrição>
   >   Tempo estimado: <X min>
   >   Materiais: <fontes usadas>
   >   Dúvidas que ficaram: <lista ou "nenhuma">
   ```

3. **Inferir e atualizar outras seções:**
   - Tópicos que o estudante diz "estou pegando" → § Tópicos em curso.
   - Tópicos que ele diz "não entendi" → § Tópicos com dificuldade + `_memoria/estrategia.md § Pontos de atenção`.
   - Tópicos que ele diz "já sei bem" → § Tópicos dominados (só se já passou em 2+ revisões anteriores; se não, deixa em "em curso").

4. **Cronograma.** Se ele estudou um tópico novo, agende revisão em 1d, 3d, 7d em `cronograma/plano.md`.

5. **Confirmar.** Mostre a entrada gravada em 3 linhas e pergunte se está certo.

## Regras

- Não invente — só registra o que o estudante disse.
- Se a descrição tem dúvida pendente, ofereça `/aula <tópico>` ou `/feynman <tópico>`.
