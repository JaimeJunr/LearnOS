---
description: Diagnóstico estruturado do estado do estudo — nota por matéria, gaps, próximos passos
argument-hint: (sem argumentos)
---

# /diagnostico

Análise estruturada do estudo: onde o estudante está, onde os gaps reais estão, e quais são os próximos 3-5 movimentos prioritários.

## Fluxo

1. **Contexto completo.** Leia em paralelo: todos os arquivos de `_memoria/`, `cronograma/plano.md`, listagem de `flashcards/`, `quizzes/`, `provas/`.

2. **Nota por dimensão (escala 0-3):**

   | Dimensão | 0 (crítico) | 1 (frágil) | 2 (ok) | 3 (forte) |
   |---|---|---|---|---|
   | Cobertura de escopo (% da ementa visto) | <30% | 30-60% | 60-85% | >85% |
   | Profundidade por matéria (acerto médio em quiz/simulado) | <40% | 40-60% | 60-80% | >80% |
   | Consistência (cumprimento do cronograma últimos 14d) | <30% | 30-60% | 60-85% | >85% |
   | Retenção (acerto em revisões 14d+) | <40% | 40-60% | 60-80% | >80% |
   | Tempo até a prova vs. escopo restante | inviável | apertado | confortável | folgado |

3. **Top 3 gaps** (pontos específicos, não genéricos):
   - "Sistema endócrino: feedback negativo confundido com positivo em 4 quizzes consecutivos."
   - "Não fez nenhum simulado cronometrado nos últimos 21 dias — não sabe ainda gestão de tempo de prova."
   - "Matéria X (peso alto na prova) tem cobertura 20% enquanto matéria Y (peso baixo) está em 80%."

4. **Top 3 forças.** Para o estudante saber o que **manter** fazendo.

5. **Próximos 3-5 movimentos prioritários**, em ordem:
   - Cada movimento = uma ação concreta com comando sugerido. Ex: `/aula feedback-negativo`, `/simulado 90`, `/cronograma` (recalibrar com nova prioridade em matéria X).

6. **Gravar.** Registre o diagnóstico em `_memoria/progresso.md`:
   ```
   > YYYY-MM-DD — /diagnostico: cobertura X%, retenção Y%, top gap: ...
   ```
   E em `_memoria/estrategia.md § Pontos de atenção` reescreva com base no top 3 gaps.

## Regras

- Honestidade. Se o cenário é ruim, diga ruim. Maquiagem prejudica o estudante.
- Cada gap precisa ser **acionável**. "Estuda mais" não é um gap. "Confunde aldosterona com ADH em questões de regulação hídrica" é.
- Não recomende mais de 5 movimentos — paralisia de escolha.
