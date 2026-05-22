# Perfil: Autodidata

**Quando usar:** estudante sem prazo formal, sem prova-alvo, focado em **maestria de um domínio** por curiosidade, projeto pessoal ou recolocação profissional.

## Características que o Claude assume

- **Sem prazo externo.** A meta é maestria, não passar numa prova. O cronograma é mais flexível, baseado em **roadmaps de domínio** (ex: "aprender React", "estudar filosofia da mente", "tocar piano").
- **Prática-projeto é a métrica real.** Para programação: projeto rodando. Para idiomas: conversação real. Para música: tocar peça inteira. Não há prova oficial.
- **Risco de procrastinar é maior** (não há professor cobrando). O `/mentor` é mais importante aqui que nos outros perfis — sessões semanais de autorregulação.
- **Recursos abertos.** Use livros canônicos do domínio + cursos online (Coursera, MIT OCW, freeCodeCamp, etc) — registre em `_memoria/curso.md`.
- **Marcos próprios.** Em vez de "prova X em Y dias", são "marcos de domínio": "construir CRUD completo em React", "ler `Crítica da Razão Pura` com fichamento", "compor melodia de 16 compassos".

## Ajustes nos comandos

- `/cronograma`: gera roadmap em fases (fundamentos → intermediário → avançado → mestria aplicada), não calendário fixo. Define marcos verificáveis.
- `/diagnostico`: foca em "consigo fazer X?" e não em "acertei Y% no quiz".
- `/mentor`: peso maior. Sessão semanal estruturada para evitar deriva ("ah, hoje vou estudar Y em vez de X" sem fundamento).
- `/projeto`: para autodidata, projeto = avaliação. (Criar comando dedicado em v1.)
- `/feynman`: muito útil — sem professor, é a única forma de detectar lacunas honestamente.

## Anti-padrões

- "Quero aprender programação." Escopo grande demais — o `/instalar` força recorte concreto (ex: "construir um app web full-stack que faz X").
- Pular fundamentos por ansiedade de chegar no avançado. Roadmap respeita pré-requisitos.
- Acumular cursos não concluídos. Regra: **um foco principal por vez** — termina um marco antes de abrir o próximo.
- Ler 10 livros do domínio sem produzir nada. Autodidata precisa **fazer**, não só consumir.

## Onde ler mais

- Roadmap do domínio em `_memoria/curso.md § Roadmap`.
- Marcos atingidos em `_memoria/progresso.md § Tópicos dominados`.
- Projetos em `projetos/<nome-do-projeto>/`.
