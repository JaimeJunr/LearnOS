---
description: Gera quiz interativo (widget HTML) com correção automática sobre um tópico
argument-hint: <tópico>
---

# /quiz $ARGUMENTS

Gera um quiz de **10 questões** sobre `$ARGUMENTS`, em formato widget HTML interativo com correção automática e explicação por alternativa.

## Fluxo

1. **Contexto.** Leia em paralelo `_memoria/curso.md`, `_memoria/estudante.md` (para calibrar nível), `_memoria/progresso.md` (para evitar repetir questões já feitas) e `materias/<materia>/` quando houver.

2. **Calibragem por perfil.**
   - Vestibulando: imite o estilo da prova-alvo (ENEM = enunciado longo contextualizado, alternativas plausíveis; FUVEST = direto, técnico).
   - Graduação/pós: estilo prova da matéria; se houver provas anteriores em `dados/`, use o estilo delas.
   - Concurseiro: literalidade da banca (Cespe, FCC, FGV, VUNESP).
   - Autodidata: pergunte o formato preferido.

3. **Gerar 10 questões.** Mistura:
   - 6 conceituais (definição, mecanismo, comparação)
   - 3 aplicação (caso clínico/situação-problema)
   - 1 desafio (integra 2+ conceitos)

   Cada questão tem 5 alternativas (A-E), uma correta, e **explicação curta para CADA alternativa** dizendo por que está certa ou errada (não só a correta).

4. **Gerar widget HTML auto-contido** em `quizzes/<materia>-<topico>-<YYYY-MM-DD>.html`:
   - HTML+CSS+JS inline, sem dependências externas.
   - Mostra questão por questão, registra resposta, no fim mostra: score, tempo total, lista de erros com explicação.
   - Botão "Refazer só os errados".
   - Funciona offline, abrindo direto no navegador.

5. **Cronograma.** Adiciona em `cronograma/plano.md` revisão deste quiz em 3 dias e 14 dias.

6. **Progresso.** Acrescenta em `_memoria/progresso.md`:
   ```
   > YYYY-MM-DD — /quiz gerado: <tópico>, 10 questões. Aguardando execução.
   ```

   Quando o estudante reportar a nota (ou abrir o quiz e voltar dizendo), atualize com o score real e os conceitos errados — esses vão para `_memoria/estrategia.md § Pontos de atenção`.

## Regras

- NUNCA mostre a resposta correta antes da resposta do estudante.
- Distratores (alternativas erradas) devem ser **plausíveis**, baseados em erros comuns/conceitos confundíveis. Sem alternativas óbvias/cômicas.
- Se há fórmulas/imagens essenciais, inclua via SVG ou MathJax (CDN inline ok se necessário).
- Ao fim, liste: `✓ Gerado: quizzes/<arquivo>.html`. Abra o arquivo para o estudante.
