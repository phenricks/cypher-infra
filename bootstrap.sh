#!/bin/bash
set -euo pipefail
# ============================================================
# CYPHER INFRA BOOTSTRAP
# Instala Hermes + perfil Cypher em Linux, macOS ou WSL.
# Nao instala temas, fontes, nem configs de terminal/editor —
# isso e pessoal do usuario.
# ============================================================

GREEN='\033[0;32m'; YELLOW='\033[1;33m'; CYAN='\033[0;36m'; NC='\033[0m'
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
PROFILE_DIR="${HOME}/.hermes/profiles/cypher"
info() { echo -e "${GREEN}[+]${NC} $1"; }
warn() { echo -e "${YELLOW}[!]${NC} $1"; }

# === 1. Install Hermes ===
echo -e "${CYAN}=== 1/4 — Hermes Agent ===${NC}"
if command -v hermes &>/dev/null; then
    info "Hermes ja instalado."
else
    info "Instalando Hermes..."
    curl -fsSL https://hermes-agent.nousresearch.com/install.sh | bash
fi

# === 2. Create Cypher profile ===
echo -e "\n${CYAN}=== 2/4 — Cypher Profile ===${NC}"
if [ -d "$PROFILE_DIR" ]; then
    info "Perfil cypher ja existe. Sobrescrevendo configs..."
else
    hermes profile create cypher --clone
fi
cp "$REPO_DIR/hermes/config.yaml" "$PROFILE_DIR/config.yaml"
cp "$REPO_DIR/hermes/SOUL.md" "$PROFILE_DIR/SOUL.md"
cp "$REPO_DIR/hermes/default-soul.md" "${HOME}/.hermes/SOUL.md"
info "Configs e personalidade aplicados."

# === 3. Skin ===
echo -e "\n${CYAN}=== 3/4 — Cypher Skin ===${NC}"
mkdir -p "${HOME}/.hermes/skins" "$PROFILE_DIR/skins"
cp "$REPO_DIR/hermes/cypher-skin.yaml" "${HOME}/.hermes/skins/cypher.yaml"
cp "$REPO_DIR/hermes/cypher-skin.yaml" "$PROFILE_DIR/skins/cypher.yaml"
hermes config set display.skin cypher --profile cypher 2>/dev/null || true
info "Skin violeta aplicado."

# Copia skills locais pro perfil (evita 'Unknown skill' no -s)
mkdir -p "$PROFILE_DIR/skills/software-development/auto-model-router"
if [ ! -f "$PROFILE_DIR/skills/software-development/auto-model-router/SKILL.md" ]; then
    cp -r "${HOME}/.hermes/skills/software-development/auto-model-router/"* "$PROFILE_DIR/skills/software-development/auto-model-router/" 2>/dev/null || true
fi

# === 4. Skills ===
echo -e "\n${CYAN}=== 4/4 — Skills ===${NC}"
if [ -f "$REPO_DIR/hermes/skills.txt" ]; then
    while IFS= read -r skill; do
        [[ -z "$skill" || "$skill" =~ ^# ]] && continue
        hermes skills install "$skill" 2>/dev/null && info "  $skill" || warn "  $skill (skip)"
    done < "$REPO_DIR/hermes/skills.txt"
fi

# === Done ===
echo ""
echo -e "${CYAN}Cypher instalado. Rode: ${GREEN}cypher${NC}"
echo ""
echo -e "${YELLOW}API Key:${NC} se nao tiver DEEPSEEK_API_KEY em ~/.hermes/profiles/cypher/.env, adicione manualmente."
