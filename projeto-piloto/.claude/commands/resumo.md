---
description: Resumo estruturado de uma fonte (PDF, transcrição, slide) em dados/
argument-hint: <caminho do arquivo ou tópico>
---

# /resumo $ARGUMENTS

Gera resumo estruturado de `$ARGUMENTS`. Pode ser:

- Caminho de arquivo em `dados/` (`dados/aulas/aula03.pdf`, `dados/transcricoes/...`)
- Um tópico (busca o material correspondente em `dados/` e `materias/`)

## Fluxo

1. **Localizar a fonte.** Se for caminho, lê direto. Se for tópico, busca em `dados/` e `materias/` os arquivos relacionados (use grep/find).

2. **Resumir em camadas (Cornell + outline):**

   ```markdown
   # Resumo — <Título>
   **Fonte:** ...
   **Gerado em:** YYYY-MM-DD

   ## TL;DR (3 linhas)
   ...

   ## Pontos-chave
   - ...
   - ...

   ## Conceitos novos (com definição curta)
   - **<termo>:** ...
   - ...

   ## Perguntas para autoestudo
   1. ...
   2. ...

   ## O que ficou pra revisar / dúvidas
   - [VERIFICAR] ...
   ```

3. **Salvar** em `resumos/<materia>-<topico>-<YYYY-MM-DD>.md`.

4. **Oferecer follow-up:**
   - Gerar flashcards das definições (`/flashcards`)
   - Gerar quiz (`/quiz`)
   - Visualizar (`/visualizar`) se o tópico é visual

5. **Cronograma + progresso.** Adicione revisão do resumo em 3d e 14d. Registre em `_memoria/progresso.md`.

## Regras

- NÃO seja um copy/paste do material. Resumo = compressão crítica.
- Marque com `[VERIFICAR]` qualquer afirmação que não está clara na fonte.
- TL;DR cabe em 3 linhas. Se não couber, está longo demais.
