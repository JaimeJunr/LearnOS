CLAUDE.md — LearnOS (meta-projeto)
==================================

> Este arquivo orienta quem está **trabalhando NO LearnOS** (manutenção, evolução do template, contribuição). NÃO confunda com o `projeto-piloto/CLAUDE.md`, que é o template copiado para cada novo projeto de estudo.

## O que é o LearnOS

OS de estudo baseado em Claude Code. Cada projeto = uma pasta (faculdade, matéria, vestibular, concurso, autodidata). O `projeto-piloto/` é o template puro; `bin/setup.sh <nome>` cria um projeto novo a partir dele.

Inspirado no [`biz-os`](https://github.com/JaimeJunr/biz-os). Mesma filosofia, foco em **aprender** em vez de **vender**.

## Estrutura do repositório

```
.
├── README.md                   ← visão pública
├── CLAUDE.md                   ← este arquivo (meta)
├── bin/
│   └── setup.sh                ← cria projeto novo copiando projeto-piloto/
├── projeto-piloto/             ← TEMPLATE (não estude aqui — copie e estude na cópia)
│   ├── CLAUDE.md
│   ├── .claude/
│   │   ├── settings.json       ← MCPs, plugins, hooks
│   │   ├── commands/           ← /instalar, /flashcards, /quiz, /cronograma, etc
│   │   └── skills/             ← skills locais (vazio na v0)
│   ├── _memoria/               ← memória estruturada
│   ├── materias/               ← uma pasta por matéria
│   ├── flashcards/             ← baralhos gerados
│   ├── quizzes/                ← quizzes gerados
│   ├── resumos/                ← resumos
│   ├── cronograma/             ← repetição espaçada
│   ├── provas/                 ← simulados, gabaritos, notas
│   ├── dados/                  ← INPUTS (aulas, livros, transcrições)
│   ├── projetos/               ← trabalhos, monografias
│   └── visualizacoes/          ← widgets HTML gerados pelo /visualizar
├── templates/
│   └── perfis/                 ← vestibulando, graduação, pós, concurseiro, autodidata
│       ├── _comportamento.md   ← FONTE ÚNICA de "como o Claude opera"
│       ├── vestibulando.md
│       ├── graduacao.md
│       ├── pos-graduacao.md
│       ├── concurseiro.md
│       └── autodidata.md
└── docs/
    └── ROADMAP.md
```

## Princípios de design

1. **Não reinventar a roda.** Toda capacidade que já existe em plugin/skill da comunidade é referenciada, não reescrita. O LearnOS é o **cola** que liga tudo, não o substituto.
2. **Memória primeiro.** Antes de gerar qualquer flashcard/quiz/aula, o Claude lê `_memoria/` para saber QUEM é o estudante, O QUE já estudou, QUAL é a prova-alvo e COMO ele prefere estudar.
3. **Baseado em evidência.** Repetição espaçada, prática recuperativa, Feynman, metacognição. Nada de "estilos de aprendizagem" e outros mitos.
4. **Português-BR é o padrão.** Toda interface, prompt, comando e arquivo de memória em PT-BR.
5. **Widgets interativos sempre que ajudar.** Quando o conceito é visual/dinâmico (ondas, leis de Newton, juros compostos, tabela periódica, linha do tempo), gere uma visualização HTML interativa em `visualizacoes/` em vez de só explicar com texto.

## Convenções de desenvolvimento

- **Edições em `projeto-piloto/` propagam para todos os projetos novos.** Cuidado.
- Slash commands em `.claude/commands/` usam frontmatter YAML com `description` em PT-BR.
- Comandos multi-fase usam fases numeradas com leitura paralela de contexto (`Read` em batch).
- Inputs do usuário usam `AskUserQuestion`, nunca listas numeradas em texto.
- Sem nomes reais de estudantes em controle de versão — use `<nome>` como placeholder.
- Mudanças de comportamento atualizam `templates/perfis/_comportamento.md` PRIMEIRO, depois propagam para os 5 perfis.
- `settings.local.json` nunca vai pro git (pode ter credenciais de MCPs).

## Plugins e MCPs declarados

O `projeto-piloto/.claude/settings.json` declara automaticamente:

**Marketplaces externos:**
- `GarethManning/education-agent-skills` — 131 skills educacionais baseadas em evidência
- `anthropics/skills` — `skill-creator`, `document-skills`, `mcp-builder`
- `anthropics/claude-plugins-official` — `design`, `frontend-design`

**MCPs:**
- `filesystem`, `memory`, `fetch`, `git` (oficiais Anthropic)
- `notion` (opcional, para sincronizar anotações)

O usuário pode desabilitar o que não usar em `.claude/settings.local.json`.

## Lacunas conhecidas (v0 → v1)

- Connector de Anki (push/pull de baralhos) — não existe MCP oficial; avaliar criar um próprio com `mcp-builder`.
- Integração com Google Calendar para bloquear horários de estudo (já existe MCP, falta amarrar).
- Importação automática de PDF de aulas/livros (depende de `document-skills` da Anthropic).
- Skill `/redacao` específica para vestibulandos (ENEM, dissertativa-argumentativa).
- Modo "estudo em grupo" (compartilhar baralho/quiz com colegas via export).

## Quando trabalhar neste repo

- **Adicionando comando novo:** crie em `projeto-piloto/.claude/commands/<nome>.md`, documente no `projeto-piloto/CLAUDE.md` §6 e no `README.md`.
- **Mudando comportamento do mentor:** edite `templates/perfis/_comportamento.md` primeiro, depois revise os 5 perfis.
- **Adicionando perfil novo:** copie um existente em `templates/perfis/`, ajuste, e atualize `/instalar` para listar.
- **Mudando MCPs/plugins padrão:** edite `projeto-piloto/.claude/settings.json` e justifique no commit.
