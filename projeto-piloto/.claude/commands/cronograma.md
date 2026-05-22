---
description: Gera ou atualiza cronograma de revisão espaçada até a prova-alvo
argument-hint: [prova ou prazo, opcional — usa _memoria/curso.md se ausente]
---

# /cronograma $ARGUMENTS

Cria/atualiza `cronograma/plano.md` com cronograma de estudo e revisão espaçada até a prova.

## Fluxo

1. **Contexto.** Leia em paralelo `_memoria/curso.md` (prova-alvo, ementa, peso por matéria), `_memoria/preferencias.md` (horas/semana, melhores horários), `_memoria/progresso.md` (o que já foi estudado), e `cronograma/plano.md` se já existir.

2. **Calcular janela.** Da data de hoje até a prova. Divida em:
   - **Fase 1 (aquisição):** primeiros 60-70% do tempo — cobrir todo o escopo.
   - **Fase 2 (consolidação):** 20-25% — revisões espaçadas + simulados.
   - **Fase 3 (afiação):** últimos 10-15% — só revisão e correção de gaps.

3. **Distribuir matérias.** Pondere pelo peso na prova (`_memoria/curso.md § peso por matéria`) e por dificuldade percebida (`_memoria/estrategia.md § pontos de atenção`). Matéria fraca + peso alto = mais horas.

4. **Repetição espaçada.** Para cada tópico/baralho/quiz gerado, agende revisões em 1d, 3d, 7d, 14d, 30d (ajuste se a prova for antes de 30d).

5. **Gerar `cronograma/plano.md`** com 3 seções:

   ```markdown
   # Cronograma — <Curso/Prova>
   **Hoje:** YYYY-MM-DD · **Prova:** YYYY-MM-DD · **Dias restantes:** N

   ## Esta semana
   - Seg: [matéria/tópico] [2h]
   - Ter: [...] [2h]
   - ...

   ## Próximas 4 semanas (granular)
   ### Semana de YYYY-MM-DD
   - [matérias e revisões devidas]

   ## Visão geral até a prova
   | Semana | Foco principal | Revisões |
   |--------|----------------|----------|
   | ...    | ...            | ...      |
   ```

6. **Gerar `cronograma/devido-hoje.md`** listando o que o estudante deve fazer hoje (1 arquivo por linha, lido pelo hook de SessionStart).

7. **Confirmar.** Mostre o resumo em 5 linhas: dias até a prova, distribuição de horas por matéria, primeira semana detalhada. Pergunte se quer ajustar.

## Regras

- Não estoure as horas/semana declaradas em `preferencias.md`. Se a janela é curta demais para cobrir tudo, fale isso explicitamente e pergunte se prioriza por peso ou por afinidade.
- Sábado/domingo: respeite as preferências; se não há horário declarado, deixe vazio.
- Reserve sempre **1 dia/semana** para folga (descanso e consolidação).
- Última semana antes da prova: SÓ revisão e simulado, nada novo.
- Ao fim, liste: `✓ Atualizado: cronograma/plano.md, cronograma/devido-hoje.md`.
