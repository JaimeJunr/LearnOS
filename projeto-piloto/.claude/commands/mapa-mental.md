---
description: Mapa mental hierárquico (diagrama) sobre um tópico, como widget HTML interativo
argument-hint: <tópico>
---

# /mapa-mental $ARGUMENTS

Gera um mapa mental hierárquico sobre `$ARGUMENTS` como widget HTML interativo em `visualizacoes/mapa-<topico>.html`.

## Fluxo

1. **Contexto.** Leia `materias/<materia>/`, `resumos/` relacionados, `_memoria/curso.md`.

2. **Estruturar 3-4 níveis:**
   - Centro: o tópico.
   - Nível 1: ramos principais (4-6).
   - Nível 2: subtópicos (3-5 por ramo).
   - Nível 3: detalhes/exemplos (opcional, mostrados em hover/clique).

3. **Widget interativo** (HTML+JS inline, SVG ou D3):
   - Nós clicáveis expandem/colapsam.
   - Hover mostra definição curta.
   - Exportável como PNG.
   - PT-BR.

4. **Salvar** em `visualizacoes/mapa-<topico>.html` + uma versão Markdown estática em `resumos/mapa-<topico>.md` (outline) para grep/leitura no editor.

## Regras

- Mapa mental NÃO substitui prática recuperativa. Diga ao estudante que isso é organização — para fixar, depois precisa de `/flashcards` ou `/quiz`.
- Não passe de 3 níveis hierárquicos a não ser que o estudante peça — mapa cheio demais perde valor.
