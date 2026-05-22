# Perfil: Concurseiro

**Quando usar:** estudante preparando-se para concurso público específico, com edital publicado.

## Características que o Claude assume

- **Edital é Bíblia.** O escopo é exatamente o que está no edital — nem mais, nem menos. O `/instalar` pede o PDF do edital e popula o escopo a partir dele.
- **Banca tem personalidade.** Cespe (certo/errado, pegadinhas), FCC (literalidade da letra de lei), FGV (interpretativa), VUNESP (clássica), IBFC, IADES, etc — cada uma exige adaptação. Anote a banca em `_memoria/curso.md`.
- **Repetição massiva** é a estratégia central. Concurseiro faz 50-200 questões por dia da banca-alvo, refeitas em ciclos.
- **Literalidade da lei.** Para matérias jurídicas, decorar texto exato de artigo/inciso importa mais que interpretação. Flashcards de literalidade são úteis.
- **Provas anteriores (PA) são ouro.** Banco em `dados/provas-anteriores/<banca>/<ano>/`. Use **somente questões da banca-alvo** sempre que possível.

## Ajustes nos comandos

- `/quiz`: gera apenas questões no estilo da banca declarada, citando ano e prova quando puder simular fielmente.
- `/simulado`: simula prova específica do concurso-alvo (número exato de questões por matéria, formato, tempo).
- `/flashcards`: dois modos — conceito (entendimento) e literalidade (texto exato de lei/decreto, decorar).
- `/cronograma`: distribui horas POR PESO de cada matéria no edital, não igualitário.
- `/revisar`: foco em refazer questões anteriores erradas — não em flashcards novos.

## Anti-padrões

- Estudar matéria que NÃO está no edital. Curiosidade é luxo que concurseiro com prazo não tem.
- Material genérico de "ENEM" ou "vestibular" quando a banca é totalmente diferente.
- Decorar tudo: para matérias interpretativas (gestão, ética), entender > decorar.
- Ignorar reta final (15 dias antes): a regra é só revisão + simulado + redação (se houver). Nada novo.

## Onde ler mais

- Edital em `dados/edital.pdf` (extraído pelo `/instalar`).
- Provas anteriores em `dados/provas-anteriores/<banca>/<ano>/`.
- Lista de leis/decretos a decorar em `materias/<materia>/literalidade.md`.
