# LearnOS

> Sistema operacional aberto de **estudo** construído sobre o Claude Code.
> Cada projeto de estudo (faculdade, matéria, vestibular, concurso, curso técnico, autodidata) vira **uma pasta**, com memória persistente, plugins de educação, MCPs e slash commands prontos.

Inspirado no [`biz-os`](https://github.com/JaimeJunr/biz-os) — mesma filosofia, foco outro:
o `biz-os` é OS para **negócios**, o `LearnOS` é OS para **aprender**.

## Por que existe

O Claude (Cowork e Claude Code) hoje não tem nada estável focado em estudo:

- O marketplace de plugins é todo corporativo (vendas, engenharia, design, finanças).
- O Productivity organiza tarefas, mas não estuda.
- Skills da comunidade como [`education-agent-skills`](https://github.com/GarethManning/education-agent-skills) (131 skills baseadas em evidência) existem, mas são voltadas a **professores**, não ao estudante.
- Recursos nativos poderosos do Claude (widgets interativos, simulações, diagramas, linhas do tempo) ficam escondidos atrás de prompts longos toda vez.

O LearnOS resolve isso amarrando tudo num template reutilizável: você roda `bin/setup.sh "fisiologia-animal"`, abre a pasta no Claude Code, e tem mentor + cronograma de revisão espaçada + gerador de flashcards/quiz/simulado + visualizações interativas + memória do que já estudou, prontos.

## Princípio

**"Um projeto de estudo = uma pasta."**
Toda a memória, materiais, flashcards, cronograma e progresso vivem dentro do diretório do projeto. O `CLAUDE.md` raiz é o cérebro persistente; o `_memoria/` é a memória estruturada lida em toda sessão.

## Camadas

O LearnOS empilha quatro camadas open-source:

1. **Base de educação** — [`GarethManning/education-agent-skills`](https://github.com/GarethManning/education-agent-skills) (131 skills baseadas em evidência: prática recuperativa, repetição espaçada, metacognição, letramento em IA).
2. **Camada oficial Anthropic** — `document-skills`, `skill-creator`, `mcp-builder` + MCPs oficiais (`filesystem`, `memory`, `fetch`, `git`).
3. **Visualização e design** — `frontend-design` e plugin `design` da Anthropic, para os widgets interativos (simulações, diagramas, linhas do tempo, tabelas filtráveis) que o Claude consegue gerar nativamente.
4. **Camada LearnOS** — slash commands em PT-BR (`/flashcards`, `/quiz`, `/cronograma`, `/simulado`, `/mentor`, `/feynman`, `/visualizar`, `/aula`, etc) que orquestram as três camadas acima usando o contexto do `_memoria/`.

## Como usar

```bash
# 1. Clone o LearnOS
git clone https://github.com/JaimeJunr/learnos
cd learnos

# 2. Crie um projeto novo (copia projeto-piloto/ → projetos/<nome>/)
./bin/setup.sh "fisiologia-animal"

# 3. Abra no Claude Code
cd projetos/fisiologia-animal
claude

# 4. Na primeira sessão, rode o onboarding
/instalar
```

O `/instalar` faz a entrevista guiada (perfil do estudante, matéria/curso, prova-alvo, calendário, preferências de estudo) e popula o `CLAUDE.md` e os arquivos de `_memoria/`.

## Slash commands principais

| Comando | O que faz |
|---|---|
| `/instalar` | Onboarding guiado — escolha de perfil + entrevista, popula CLAUDE.md e memória |
| `/aula <tópico>` | Aula explicada do zero, com checks de compreensão tipo socrático |
| `/flashcards <tópico>` | Gera baralho de 10-20 flashcards (frente/verso), salvo em `flashcards/` |
| `/quiz <tópico>` | Gera quiz interativo (widget HTML) com correção automática |
| `/resumo <fonte>` | Resumo estruturado de PDF/aula/transcrição em `dados/` |
| `/mapa-mental <tópico>` | Mapa mental hierárquico (diagrama) do conteúdo |
| `/visualizar <conceito>` | Visualização interativa do conceito (simulação, gráfico, linha do tempo) |
| `/feynman <tópico>` | Técnica Feynman — você explica, Claude detecta lacunas |
| `/cronograma <prova ou prazo>` | Cronograma de revisão espaçada (Ebbinghaus) até a prova |
| `/revisar` | Sessão de revisão do dia, com base no cronograma e flashcards devidos |
| `/simulado <duração>` | Simulado cronometrado em formato de prova real |
| `/mentor` | Conversa estruturada com mentor (metacognição, ajuste de estratégia, autorregulação) |
| `/diagnostico` | Análise do seu estudo — nota por matéria, gaps, próximos passos |
| `/progresso` | Atualiza `_memoria/progresso.md` com o que foi estudado hoje |

Cada comando lê o `CLAUDE.md` e o `_memoria/` antes de agir.

## Perfis prontos

Em `templates/perfis/`:

- **Vestibulando** — ENEM, vestibular tradicional. Foco em conteúdo amplo + simulados cronometrados.
- **Graduação** — ensino superior. Foco em matéria semestral, trabalhos, provas finais.
- **Pós / Mestrado / Doutorado** — leitura crítica, papers, escrita acadêmica.
- **Concurseiro** — edital específico, banca, repetição massiva.
- **Autodidata** — sem prazo formal, foco em maestria de um domínio.

O `/instalar` adapta o `CLAUDE.md` ao perfil escolhido.

## Status

Versão 0 — esqueleto e skills essenciais. Veja [`docs/ROADMAP.md`](docs/ROADMAP.md).

## Licença

MIT — use, adapte, contribua.
