#!/bin/bash
# ============================================================================
# Cyber Shell Setup - Désinstallation
# ============================================================================

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo -e "${YELLOW}Désinstallation de Cyber Shell Setup...${NC}"

# Supprimer la configuration du .zshrc
if [ -f "$HOME/.zshrc" ]; then
    sed -i '/# >>> Cyber Shell Setup >>>/,/# <<< Cyber Shell Setup <<</d' "$HOME/.zshrc"
    echo -e "${GREEN}[✓] Configuration supprimée du .zshrc${NC}"
fi

# Supprimer zsh-autosuggestions
if [ -d "$HOME/.zsh/zsh-autosuggestions" ]; then
    rm -rf "$HOME/.zsh/zsh-autosuggestions"
    echo -e "${GREEN}[✓] zsh-autosuggestions supprimé${NC}"
fi

# Optionnel: supprimer Atuin
echo -e "${YELLOW}[?] Voulez-vous aussi supprimer Atuin? (y/n)${NC}"
read -r response
if [[ "$response" =~ ^[Yy]$ ]]; then
    rm -rf "$HOME/.atuin"
    echo -e "${GREEN}[✓] Atuin supprimé${NC}"
fi

echo -e "${GREEN}[✓] Désinstallation terminée${NC}"
echo -e "${YELLOW}Redémarrez votre terminal pour appliquer les changements.${NC}"
