---
description: Gera uma visualização HTML interativa de um conceito (simulação, gráfico, diagrama, linha do tempo, tabela)
argument-hint: <conceito>
---

# /visualizar $ARGUMENTS

Gera widget HTML interativo auto-contido para o conceito `$ARGUMENTS`. Salva em `visualizacoes/<nome>.html` e abre.

## Decidir o tipo de visualização

| Tipo de conceito | Visualização ideal |
|---|---|
| Física (ondas, forças, óptica, circuitos) | **Simulação** com sliders (frequência, amplitude, massa, ângulo) e canvas/SVG animado. |
| Química (tabela periódica, reações) | **Tabela filtrável** ou diagrama de reação interativo. |
| Biologia (ciclos, sistemas) | **Diagrama clicável** com tooltips em cada órgão/enzima/etapa. |
| Matemática (funções, geometria, juros) | **Gráfico interativo** com sliders de parâmetros. |
| História / evolução de área | **Linha do tempo** clicável com marcos. |
| Frameworks / modelos (SWOT, 4P, Bloom) | **Diagrama** (Venn, quadrante, pirâmide) com seções clicáveis. |
| Estruturas de dados / algoritmos | **Animação passo-a-passo** com controle de play/pause/step. |
| Estatística (distribuições) | **Gráfico** com sliders para média, desvio. |

Se o conceito não cai claramente em nenhum desses, use diagrama clicável genérico.

## Requisitos do arquivo HTML

- **Auto-contido.** HTML+CSS+JS inline. Sem dependências externas, exceto MathJax/D3/Chart.js via CDN se realmente necessário (e neste caso comente o porquê no topo do arquivo).
- **Funciona offline** ao abrir direto no navegador (`file://...`).
- **Responsivo** — desktop e mobile.
- **Interativo de verdade.** Não basta mostrar imagem; o estudante precisa **poder mexer** (slider, clique, hover, drag, play/pause).
- **Tooltips/explicações inline** quando o usuário interage — não exige scroll para outra parte da tela.
- **PT-BR** em todos os textos.

## Após gerar

1. Salva em `visualizacoes/<conceito-slug>.html`.
2. Acrescenta em `_memoria/progresso.md`:
   ```
   > YYYY-MM-DD — /visualizar: <conceito>, widget salvo em visualizacoes/<arquivo>.html
   ```
3. Mostra ao estudante uma frase curta sobre o que ele pode mexer no widget e abre o arquivo.

## Regras

- Se o conceito é puramente textual (definição de palavra, regra gramatical sem padrão visual), **não force visualização** — diga que neste caso flashcards ou aula servem melhor, e ofereça `/flashcards` ou `/aula`.
- Nunca invente dados em gráficos. Se precisa de valores reais (ex: linha do tempo da IA), use eventos verificáveis e cite a fonte no rodapé do widget.
