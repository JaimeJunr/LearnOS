# Memória estruturada — LearnOS

Índice dos arquivos lidos automaticamente pelo Claude em toda sessão.
Mantenha cada arquivo curto e atualizado. Histórico longo vai em `dados/historico/`.

| Arquivo | Para que serve | Atualizado por |
|---|---|---|
| [`estudante.md`](estudante.md) | Quem é o estudante, perfil, objetivo | `/instalar`, manual |
| [`curso.md`](curso.md) | Curso/matéria, escopo, prova-alvo, ementa | `/instalar`, manual |
| [`estrategia.md`](estrategia.md) | Foco do momento, meta da semana, anti-foco, pontos de atenção | `/mentor`, `/diagnostico` |
| [`preferencias.md`](preferencias.md) | Como gosta de estudar, horários, restrições, idioma | `/instalar`, manual |
| [`progresso.md`](progresso.md) | O que já foi estudado, com timestamps e resultados | automático em toda sessão |

## Regra de atualização

Quando uma informação nova aparece numa sessão, ela vai para o arquivo certo **na hora**, sem perguntar. O Claude lista no fim da resposta o que mudou:

`✓ Atualizado: _memoria/progresso.md (+sessão endócrino), _memoria/estrategia.md (+ponto de atenção: feedback negativo)`
