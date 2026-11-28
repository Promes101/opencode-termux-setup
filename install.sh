#!/data/data/com.termux/files/usr/bin/bash
# Instala o OpenCode no Termux e restaura a configuração salva em config/.
# Uso: bash install.sh
set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
CONFIG_SRC="$REPO_DIR/config"
CONFIG_DST="${XDG_CONFIG_HOME:-$HOME/.config}/opencode"
INSTALL_URL="https://raw.githubusercontent.com/C04-wq/opencode-termux/main/install.sh"

info()  { printf '\033[32m==>\033[0m %s\n' "$*"; }
warn()  { printf '\033[33m!!\033[0m %s\n' "$*"; }
die()   { printf '\033[31mERRO:\033[0m %s\n' "$*" >&2; exit 1; }

# ---------------------------------------------------------------- plataforma
ARCH="$(uname -m)"
[ "$ARCH" = "aarch64" ] || die "arquitetura '$ARCH' não suportada. É necessário ARM64 (aarch64)."

command -v pkg >/dev/null 2>&1 || die "este script precisa rodar dentro do Termux."

# --------------------------------------------------------------- dependências
info "Atualizando pacotes do Termux..."
pkg update -y >/dev/null 2>&1 || warn "pkg update falhou; seguindo mesmo assim."

info "Instalando dependências (git, curl, tar, coreutils, certificados)..."
pkg install -y git curl tar coreutils ca-certificates

# ------------------------------------------------------------------ opencode
if command -v opencode >/dev/null 2>&1; then
  info "OpenCode já instalado: $(opencode --version 2>/dev/null || echo '?')"
  info "Verificando atualizações..."
  opencode-termux update || warn "não foi possível atualizar agora; mantendo a versão atual."
else
  info "Instalando o OpenCode..."
  curl -fsSL "$INSTALL_URL" | bash
fi

# ------------------------------------------------------------------- config
if [ -d "$CONFIG_SRC" ] && [ -n "$(ls -A "$CONFIG_SRC" 2>/dev/null)" ]; then
  info "Restaurando configuração em $CONFIG_DST ..."
  mkdir -p "$CONFIG_DST"
  # Copia sem sobrescrever o que já existe no aparelho.
  (cd "$CONFIG_SRC" && tar -cf - .) | (cd "$CONFIG_DST" && tar -xf - --skip-old-files) \
    || warn "alguns arquivos não puderam ser copiados (provavelmente já existiam)."
else
  info "Nenhuma configuração salva em config/ — nada a restaurar."
fi

# -------------------------------------------------------------------- final
info "Versão instalada: $(opencode --version 2>/dev/null || echo 'desconhecida')"
cat <<'EOF'

Próximos passos:
  1. Rode:  opencode auth login
  2. Escolha seu provedor (ex.: OpenCode Console) e conclua o login.
  3. Abra o OpenCode:  opencode

Dica: para salvar ajustes depois, rode  bash backup.sh  e faça git push.
EOF
