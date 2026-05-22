# Roadmap LearnOS

## v0 (atual) — esqueleto + skills essenciais

- [x] Estrutura espelhada no biz-os (`projeto-piloto/` como template, `bin/setup.sh`)
- [x] Memória estruturada em `_memoria/` (estudante, curso, estratégia, preferências, progresso)
- [x] 5 perfis (vestibulando, graduação, pós, concurseiro, autodidata)
- [x] Slash commands principais: `/instalar`, `/aula`, `/flashcards`, `/quiz`, `/resumo`, `/mapa-mental`, `/visualizar`, `/feynman`, `/cronograma`, `/revisar`, `/simulado`, `/mentor`, `/diagnostico`, `/progresso`
- [x] Settings.json com marketplaces externos (`education-agent-skills`, `anthropics/skills`, `claude-plugins-official`) e MCPs (`filesystem`, `memory`, `fetch`, `git`, `notion` opcional)
- [x] Hooks de SessionStart (avisa se `_memoria` está vazio, avisa se há revisões devidas)

## v1 — completude

- [ ] `/redacao` — específico para vestibulandos ENEM (estrutura dissertativa-argumentativa, banco de repertório, correção rubrica oficial)
- [ ] `/argumentar` — específico para pós (Claude joga advogado do diabo)
- [ ] `/projeto` — gerencia trabalho longo (TCC, monografia, app pessoal): backlog, milestones, deadline, escrita iterativa
- [ ] `/extrair <pdf>` — usa `document-skills` para extrair conteúdo de PDFs de aula/livro em `dados/` e gerar resumo
- [ ] Sincronização opcional com Google Calendar para bloquear horários de estudo no calendário real
- [ ] Sincronização opcional com Notion (anotações ↔ `materias/`)
- [ ] Modo "tutor de prova oral" — Claude faz perguntas em voz alta (TTS) e o estudante responde
- [ ] Banco compartilhado de questões dentro do projeto (questão usada em quiz nunca repete em simulado da mesma semana)

## v2 — comunidade

- [ ] Marketplace de "configurações prontas" — pacotes pré-recheados para vestibulares específicos (ENEM 2026, FUVEST 2026), concursos (PRF, Receita), graduações (Medicina 1º ano, Eng. Civil 4º semestre)
- [ ] MCP server próprio para Anki (push/pull baralhos)
- [ ] Skill `/export-anki` que exporta `flashcards/*.json` para .apkg
- [ ] Skill `/import-anki` que importa baralhos comunidade
- [ ] Plugin "LearnOS" no marketplace oficial da Anthropic (após validar com usuários reais)

## v3 — pesquisa

- [ ] Métricas de aprendizagem agregadas por usuário (tempo até dominar tópico, taxa de retenção por estratégia) — privadas, locais
- [ ] Adaptação automática do intervalo de revisão por desempenho (SM-2 / FSRS)
- [ ] Detecção de "estudante em sofrimento" (queda brusca de consistência, gaps recorrentes) → escalação para mentor humano se configurado
