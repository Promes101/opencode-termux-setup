#!/data/data/com.termux/files/usr/bin/bash
# Copia a configuração SEGURA do OpenCode para config/ (sem credenciais).
# Uso: bash backup.sh
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_SRC="${XDG_CONFIG_HOME:-$HOME/.config}/opencode"
CONFIG_DST="$REPO_DIR/config"

# Somente estes itens são copiados. Nada de service.json, auth.json, *.db ou logs.
ITEMS=(opencode.json cli.json AGENTS.md agents commands skills plugins themes tui.json)

info() { printf '\033[32m==>\033[0m %s\n' "$*"; }

[ -d "$CONFIG_SRC" ] || { echo "Nada para salvar: $CONFIG_SRC não existe."; exit 0; }

mkdir -p "$CONFIG_DST"
saved=0
for item in "${ITEMS[@]}"; do
  if [ -e "$CONFIG_SRC/$item" ]; then
    cp -a "$CONFIG_SRC/$item" "$CONFIG_DST/"
    info "salvo: $item"
    saved=$((saved + 1))
  fi
done

if [ "$saved" -eq 0 ]; then
  echo "Nenhum arquivo de configuração encontrado em $CONFIG_SRC."
  echo "Crie um opencode.json (ou agentes/comandos) e rode de novo."
  exit 0
fi

info "Backup concluído em $CONFIG_DST"
cat <<'EOF'

Para enviar ao GitHub:
  git add -A
  git commit -m "backup da configuração"
  git push
EOF
