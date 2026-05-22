---
description: Sessão de revisão do dia — flashcards devidos + tópicos da janela espaçada
argument-hint: [duração em minutos, opcional, padrão 30]
---

# /revisar $ARGUMENTS

Conduza uma sessão de revisão de **$ARGUMENTS minutos** (padrão 30) com base no cronograma.

## Fluxo

1. **Identificar o que revisar.** Leia `cronograma/devido-hoje.md` (se existir) ou calcule a partir de `cronograma/plano.md` o que está devido hoje. Inclua:
   - Flashcards com `next_review <= hoje` em `flashcards/*.json`
   - Tópicos com revisão devida hoje em `cronograma/plano.md`
   - Quizzes que aguardam segunda passada (3d, 14d)

2. **Estimar tempo.** Cada flashcard ~30s; quiz de 10 questões ~10min; tópico revisado por mini-quiz oral ~5min. Ajuste a quantidade para caber em $ARGUMENTS minutos.

3. **Conduzir.**
   - **Flashcards primeiro** (warm-up). Mostre a frente, espere o estudante dizer a resposta, mostre o verso. Pergunte: "acertei / acertei com esforço / errei". Atualize `next_review`:
     - Acertei → próxima em 2x o intervalo anterior (cap em 90 dias).
     - Acertei com esforço → próxima em 1.5x.
     - Errei → próxima em 1 dia (volta ao começo).
   - **Mini-quiz oral por tópico devido.** 2-3 perguntas socráticas; se errar, refaz a explicação curta.

4. **Encerrar.**
   - Resumo: X flashcards acertados, Y errados, Z tópicos revisados.
   - Atualizar `flashcards/*.json` com `next_review` recalculado.
   - Atualizar `cronograma/plano.md` com próximas revisões.
   - Atualizar `_memoria/progresso.md`:
     ```
     > YYYY-MM-DD — /revisar: N cards, X tópicos, score Y%
     ```
   - Conceitos errados → `_memoria/estrategia.md § Pontos de atenção`.

## Regras

- Não revele a resposta antes de o estudante tentar.
- Errou? Não é "tudo bem". É: "ok, esse é um gap. vamos voltar 1 minuto no conceito". Reexplique curto e siga.
- Respeite os $ARGUMENTS minutos — não estoure 50% sem perguntar.
- Ao fim, ofereça: gerar cronograma atualizado (`/cronograma`), aprofundar um conceito errado (`/aula <conceito>`), ou encerrar.
