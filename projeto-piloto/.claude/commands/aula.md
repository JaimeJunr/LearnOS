---
description: Aula explicada do zero sobre um tópico, com checks de compreensão e visualização quando útil
argument-hint: <tópico>
---

# /aula $ARGUMENTS

Conduza uma aula sobre `$ARGUMENTS`, no estilo **explicação ativa** — não é um texto longo despejado, é uma aula com pausas para confirmar que o estudante está acompanhando.

## Fluxo

1. **Contexto.** Leia `_memoria/estudante.md`, `_memoria/curso.md`, `_memoria/preferencias.md`, `_memoria/progresso.md`. Veja se o estudante já estudou pré-requisitos relacionados.

2. **Estrutura da aula (4 blocos curtos, ~5min cada):**

   - **Bloco 1 — Por que isso importa.** Em 3-5 linhas, ancore o tópico em algo concreto: aplicação, fenômeno observável, conexão com algo que ele já sabe.
   - **Bloco 2 — Conceito central.** A definição/mecanismo principal. Use uma analogia se ajudar. **Se o tópico tem dimensão visual/dinâmica, gere `visualizacoes/<topico>.html` agora** (widget interativo: simulação, gráfico, diagrama) e abra junto.
   - **Bloco 3 — Detalhes que importam.** Variações, casos limite, conexões com outros tópicos.
   - **Bloco 4 — Erros comuns.** O que estudante geralmente confunde / esquece neste tópico.

3. **Check de compreensão após cada bloco.** Faça **1 pergunta socrática** (não múltipla escolha — pergunta aberta que exige reformular com palavras próprias). Espere o estudante responder. Se a resposta tem lacuna, volte e reexplique o pedaço específico (não a aula inteira). Se a resposta está boa, siga.

4. **Encerramento.**
   - Pergunte se ele quer:
     - Flashcards do que foi visto (`/flashcards <topico>`)
     - Quiz pra testar (`/quiz <topico>`)
     - Aprofundar em algum subtópico
     - Pular para outro
   - Registre em `_memoria/progresso.md`:
     ```
     > YYYY-MM-DD — /aula: <tópico>, blocos 1-4 cobertos, [N] checks ok, [conceitos com dificuldade: ...]
     ```
   - Acrescente em `cronograma/plano.md` revisões em 1d, 3d, 7d.

## Regras

- NUNCA despejar 800 palavras sem pausa. Bloco curto → pergunta → resposta → próximo bloco.
- NUNCA dizer "ótima pergunta" ou "você está indo muito bem" sem que esteja. Feedback honesto.
- Se o estudante responde "sei lá" ou "não entendi", **não pule** — reformule do zero com analogia diferente.
- Use visualização interativa (`/visualizar` embutido) sempre que o tópico tiver dimensão dinâmica/visual.
- PT-BR, vocabulário ajustado ao perfil.
