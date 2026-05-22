---
description: Onboarding guiado do LearnOS — escolhe perfil, faz entrevista e popula CLAUDE.md + memória
argument-hint: (sem argumentos)
---

# /instalar

Você está iniciando um projeto de estudo novo no LearnOS. Conduza a entrevista guiada em 5 blocos, escolhendo o perfil certo e populando os arquivos de memória.

## Fluxo

**Fase 1 — Perfil (use `AskUserQuestion`)**

Pergunte qual perfil melhor descreve a situação atual do estudante:

- Vestibulando (ENEM, vestibular tradicional)
- Graduação (ensino superior em curso)
- Pós / Mestrado / Doutorado
- Concurseiro (edital específico)
- Autodidata (sem prazo formal)

Leia `templates/perfis/<perfil-escolhido>.md` para entender as particularidades.

**Fase 2 — Entrevista (uma `AskUserQuestion` por bloco, no máximo 3-4 opções por pergunta)**

Colete em ordem:

1. **Quem é você** — nome, série/semestre, objetivo principal, por que importa
2. **O que está estudando** — curso/prova, instituição, data da prova, formato (múltipla escolha/dissertativa/redação/prática), peso por matéria
3. **Matérias e escopo** — lista das matérias/tópicos com escopo em 1 linha cada
4. **Tempo e ritmo** — horas/semana disponíveis, melhores horários, duração ideal de sessão
5. **Preferências e restrições** — estratégias que funcionam/não funcionam, limitações (TDAH, ansiedade, acesso a materiais), tom de feedback

Para perguntas com lista aberta (matérias, horários), faça pergunta de texto livre via mensagem normal — não force `AskUserQuestion` em tudo.

**Fase 3 — Popular arquivos (em paralelo, batch de `Edit`)**

Atualize todos de uma vez:

- `CLAUDE.md` § 1, 2, 3, 7 — preencha placeholders `[PREENCHER]`
- `_memoria/estudante.md` — substitua todos os `[PENDENTE]`
- `_memoria/curso.md` — substitua todos os `[PENDENTE]`, monte a ementa com base nas matérias coletadas
- `_memoria/estrategia.md` — defina foco do momento (a matéria mais urgente) e meta da semana realista
- `_memoria/preferencias.md` — substitua todos os `[PENDENTE]`

Crie também:

- `materias/<nome>/README.md` para cada matéria informada, com escopo em 1 linha + placeholder de ementa
- `cronograma/plano.md` inicial com base na data da prova (próximas 4 semanas em granularidade fina, resto em granularidade semanal)

**Fase 4 — Bloco de comportamento**

Concatene `templates/perfis/_comportamento.md` ao fim de `CLAUDE.md` (já vem como placeholder no template; só substitua o comentário pelo conteúdo real do `_comportamento.md`, ajustando trechos específicos do perfil quando o `templates/perfis/<perfil>.md` indicar).

**Fase 5 — Confirmar e propor próximo passo**

Mostre um resumo do que foi configurado em 5-7 linhas e pergunte (via `AskUserQuestion`) qual o próximo movimento:

- Gerar um cronograma de estudos até a prova (`/cronograma`)
- Diagnosticar o estado atual (`/diagnostico`)
- Começar pela matéria mais urgente com uma aula (`/aula`)
- Gerar flashcards do primeiro tópico (`/flashcards`)

## Regras

- Use `AskUserQuestion` para escolhas de até 4 opções. Use mensagem normal para resposta aberta.
- Não force resposta — se o estudante diz "não sei ainda", marque o campo como `[A DEFINIR]` em vez de `[PENDENTE]`.
- Tudo em PT-BR.
- Ao fim, liste numa linha: `✓ Configurado: CLAUDE.md, _memoria/{5 arquivos}, materias/{N pastas}, cronograma/plano.md`.
