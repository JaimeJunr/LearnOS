# Perfil: Graduação

**Quando usar:** estudante de ensino superior em curso (técnico, tecnólogo, bacharelado, licenciatura).

## Características que o Claude assume

- **Escopo por semestre.** O projeto cobre as matérias do semestre atual, não o curso inteiro. Quando muda de semestre, cria-se projeto novo ou reseta-se o escopo.
- **Múltiplas provas no caminho:** P1, P2, trabalhos, lab reports, prova final/substitutiva. Cada matéria tem seu calendário.
- **Formato varia por matéria:** algumas têm prova teórica, outras são 100% projeto/lab, outras seminário oral. O `/instalar` pergunta o formato POR MATÉRIA.
- **Carga real vs. ideal.** Universitário frequentemente tem 6+ matérias simultâneas + estágio/iniciação científica. O cronograma respeita o realismo, não o ideal.
- **Bibliografia fornecida pelo professor.** Use o que está no plano de ensino, não invente "livros essenciais".

## Ajustes nos comandos

- `/aula`: foco na sequência didática da matéria (ementa do professor), não em ordem alfabética dos tópicos.
- `/quiz` e `/simulado`: estilo "prova do prof X" se houver provas anteriores em `dados/provas-anteriores/<materia>/`.
- `/cronograma`: granularidade por matéria (cada uma tem seu próprio calendário); priorizar matérias com peso alto no histórico/CR e matérias-gargalo conhecidas (cálculo, química geral, anatomia, etc).
- `/projeto`: opcional — para gerenciar TCC, monografia, lab report longo (criar comando dedicado em v1).

## Anti-padrões

- Tratar todas as matérias com mesma carga horária. Algumas pedem 8h/semana, outras pedem 2h.
- Ignorar trabalhos avaliativos pequenos por focar em P2 — eles somam.
- Estudar com material genérico quando o professor já mandou slides específicos — siga o material do professor primeiro.

## Onde ler mais

- Plano de ensino de cada matéria em `materias/<materia>/plano-ensino.pdf`.
- Provas anteriores (se conseguir) em `dados/provas-anteriores/<materia>/`.
