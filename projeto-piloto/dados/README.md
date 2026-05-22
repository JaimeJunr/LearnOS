# dados/

Pasta de **INPUTS**: tudo que vem de fora do LearnOS e serve de fonte para o estudo.

## Convenções de subpasta

- `aulas/` — slides, PDFs, transcrições de aula do professor.
- `livros/` — capítulos de livro, e-books, artigos longos.
- `transcricoes/` — transcrições de aulas/vídeos (Whisper, YouTube subtitles, podcasts).
- `provas-anteriores/<banca-ou-curso>/<ano>/` — provas de anos anteriores (essenciais para `/simulado` e `/quiz` calibrarem estilo).
- `papers/<area>/` — papers científicos (perfil pós).
- `edital.pdf` — para concurseiros, o edital oficial.

Quando um subprojeto/matéria acumula 3+ arquivos, crie um `README.md` curto no subdir explicando contexto.

## Regras

- Arquivos binários (PDF, imagens) ficam aqui (nunca em `materias/` direto).
- Nada confidencial em commit público — `dados/` está fora do `.gitignore` por padrão, mas se você está versionando o projeto em repo público, considere ignorar `dados/` no `.gitignore` local.
- Use nomes descritivos: `aula03-fisiologia-endocrina-2026-05-15.pdf` em vez de `aula3.pdf`.
