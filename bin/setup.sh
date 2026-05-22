#!/usr/bin/env bash
# LearnOS — cria um projeto de estudo novo a partir de projeto-piloto/
#
# Uso:
#   ./bin/setup.sh "fisiologia-animal"
#   ./bin/setup.sh "engenharia-software"
#   ./bin/setup.sh "enem-2026"
#
# Cria projetos/<nome>/ como cópia limpa de projeto-piloto/.

set -euo pipefail

if [ $# -lt 1 ]; then
  echo "Uso: $0 <nome-do-projeto>"
  echo "Ex:  $0 fisiologia-animal"
  exit 1
fi

NOME="$1"
RAIZ="$(cd "$(dirname "$0")/.." && pwd)"
DESTINO="$RAIZ/projetos/$NOME"

if [ -d "$DESTINO" ]; then
  echo "❌ Já existe: $DESTINO"
  exit 1
fi

mkdir -p "$RAIZ/projetos"
cp -r "$RAIZ/projeto-piloto" "$DESTINO"

# Limpa qualquer settings.local.json herdado por engano
rm -f "$DESTINO/.claude/settings.local.json"

# Inicia git no projeto (opcional — o usuário pode ignorar)
if command -v git >/dev/null 2>&1; then
  (cd "$DESTINO" && git init -q && git add -A && git commit -q -m "chore: bootstrap LearnOS para $NOME" || true)
fi

cat <<EOF

✅ Projeto criado em: $DESTINO

Próximos passos:
  1. cd projetos/$NOME
  2. claude
  3. No Claude Code, rode:  /instalar

O /instalar faz a entrevista guiada (perfil, matéria, prova-alvo, calendário)
e popula CLAUDE.md + _memoria/.

EOF
