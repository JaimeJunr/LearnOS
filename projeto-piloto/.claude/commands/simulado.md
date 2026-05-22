---
description: Simulado cronometrado no formato da prova-alvo
argument-hint: <duração em minutos ou nome>
---

# /simulado $ARGUMENTS

Gera e conduz um simulado cronometrado no formato da prova-alvo, com correção e diagnóstico ao final.

## Fluxo

1. **Contexto.** Leia `_memoria/curso.md` (formato da prova, peso por matéria), `_memoria/progresso.md` (o que foi estudado — calibra o nível), provas anteriores em `dados/` se existirem (use o estilo).

2. **Calibragem.**
   - **Vestibulando:** simulado por área (ciências da natureza, humanas, linguagens, matemática) ou completo. Estilo ENEM/FUVEST.
   - **Graduação:** simulado da P1/P2 com dificuldade equivalente à da matéria.
   - **Concurseiro:** mesmo formato exato da banca.
   - **Autodidata:** formato escolhido na conversa.

3. **Gerar widget HTML** em `provas/simulado-<YYYY-MM-DD>.html`:
   - Timer regressivo em destaque.
   - Navegação por questão, marcar para revisar depois.
   - Sem corretor automático visível durante a prova.
   - Botão "Encerrar" libera o gabarito.

4. **Quantidade de questões:** proporcional ao tempo (regra geral: 3min/questão para múltipla escolha curta, 5min para enunciado longo, 30min para dissertativa).

5. **Pós-simulado.** Quando o estudante reportar o resultado:
   - Pegue a lista de erros.
   - Diagnostique: lacuna de conteúdo? falha de leitura? falta de tempo? confusão entre conceitos parecidos?
   - Para cada erro, registre em `_memoria/estrategia.md § Pontos de atenção` o conceito específico.
   - Acrescente em `cronograma/plano.md` revisão dos conceitos errados em 1d e 3d.
   - Atualize `_memoria/progresso.md`:
     ```
     > YYYY-MM-DD — /simulado: N questões, score X%, tempo Y min. Erros principais: <lista>.
     ```

## Regras

- Distratores plausíveis, baseados em erros típicos.
- Dissertativa: dê **rubrica de correção** explícita após o estudante entregar — não só nota, mas critério a critério.
- Honestidade: se o desempenho é fraco, diga claramente o que precisa atacar. Sem maquiagem.
