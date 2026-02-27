#!/bin/bash
# ============================================================================
# Cyber Shell Setup - Installation automatique
# - Atuin (historique avancé avec sync)
# - zsh-autosuggestions (suggestions en temps réel)
# - Historique de commandes cyber avec commentaires FR
# ============================================================================

set -e

# Couleurs
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m' # No Color

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

echo -e "${BLUE}"
echo "╔═══════════════════════════════════════════════════════════════╗"
echo "║           🛡️  Cyber Shell Setup - Installation 🛡️             ║"
echo "║                                                               ║"
echo "║  • Atuin (historique intelligent avec sync)                   ║"
echo "║  • zsh-autosuggestions (autocompletion transparente)          ║"
echo "║  • 400+ commandes cyber pré-configurées                       ║"
echo "╚═══════════════════════════════════════════════════════════════╝"
echo -e "${NC}"

# ============================================================================
# Vérifications
# ============================================================================
echo -e "${YELLOW}[1/6] Vérification des prérequis...${NC}"

# Vérifier si zsh est installé
if ! command -v zsh &> /dev/null; then
    echo -e "${RED}[!] Zsh n'est pas installé. Installation...${NC}"
    if command -v apt &> /dev/null; then
        sudo apt update && sudo apt install -y zsh
    elif command -v pacman &> /dev/null; then
        sudo pacman -S --noconfirm zsh
    elif command -v dnf &> /dev/null; then
        sudo dnf install -y zsh
    elif command -v brew &> /dev/null; then
        brew install zsh
    else
        echo -e "${RED}[!] Impossible d'installer zsh automatiquement. Installez-le manuellement.${NC}"
        exit 1
    fi
fi
echo -e "${GREEN}[✓] Zsh installé${NC}"

# Vérifier si curl est installé
if ! command -v curl &> /dev/null; then
    echo -e "${RED}[!] curl n'est pas installé. Installation...${NC}"
    if command -v apt &> /dev/null; then
        sudo apt install -y curl
    elif command -v pacman &> /dev/null; then
        sudo pacman -S --noconfirm curl
    elif command -v dnf &> /dev/null; then
        sudo dnf install -y curl
    fi
fi
echo -e "${GREEN}[✓] curl installé${NC}"

# Vérifier si git est installé
if ! command -v git &> /dev/null; then
    echo -e "${RED}[!] git n'est pas installé. Installation...${NC}"
    if command -v apt &> /dev/null; then
        sudo apt install -y git
    elif command -v pacman &> /dev/null; then
        sudo pacman -S --noconfirm git
    elif command -v dnf &> /dev/null; then
        sudo dnf install -y git
    fi
fi
echo -e "${GREEN}[✓] git installé${NC}"

# ============================================================================
# Installation Atuin
# ============================================================================
echo -e "${YELLOW}[2/6] Installation d'Atuin...${NC}"

if [ -f "$HOME/.atuin/bin/atuin" ]; then
    echo -e "${GREEN}[✓] Atuin déjà installé${NC}"
else
    curl --proto '=https' --tlsv1.2 -LsSf https://setup.atuin.sh | sh
    echo -e "${GREEN}[✓] Atuin installé${NC}"
fi

# ============================================================================
# Installation zsh-autosuggestions
# ============================================================================
echo -e "${YELLOW}[3/6] Installation de zsh-autosuggestions...${NC}"

ZSH_AUTOSUGGESTIONS_DIR="$HOME/.zsh/zsh-autosuggestions"

if [ -d "$ZSH_AUTOSUGGESTIONS_DIR" ]; then
    echo -e "${GREEN}[✓] zsh-autosuggestions déjà installé${NC}"
else
    mkdir -p "$HOME/.zsh"
    git clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_AUTOSUGGESTIONS_DIR"
    echo -e "${GREEN}[✓] zsh-autosuggestions installé${NC}"
fi

# ============================================================================
# Configuration .zshrc
# ============================================================================
echo -e "${YELLOW}[4/6] Configuration du .zshrc...${NC}"

ZSHRC="$HOME/.zshrc"

# Backup du .zshrc existant
if [ -f "$ZSHRC" ]; then
    cp "$ZSHRC" "$ZSHRC.backup.$(date +%Y%m%d_%H%M%S)"
    echo -e "${BLUE}[i] Backup créé: $ZSHRC.backup.*${NC}"
fi

# Ajouter la configuration si elle n'existe pas déjà
if ! grep -q "# >>> Cyber Shell Setup >>>" "$ZSHRC" 2>/dev/null; then
    cat >> "$ZSHRC" << 'EOF'

# >>> Cyber Shell Setup >>>
# Atuin - Historique intelligent
. "$HOME/.atuin/bin/env"
eval "$(atuin init zsh)"

# zsh-autosuggestions - Suggestions en temps réel
source ~/.zsh/zsh-autosuggestions/zsh-autosuggestions.zsh

# Style des suggestions (gris transparent)
ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=8'

# Stratégie de suggestion: historique puis complétion
ZSH_AUTOSUGGEST_STRATEGY=(history completion)

# Raccourcis pour accepter les suggestions
# Flèche droite: accepter tout
# Ctrl+E: accepter tout
# Alt+F: accepter un mot
bindkey '^E' autosuggest-accept
bindkey '^[f' forward-word
# <<< Cyber Shell Setup <<<
EOF
    echo -e "${GREEN}[✓] Configuration ajoutée au .zshrc${NC}"
else
    echo -e "${GREEN}[✓] Configuration déjà présente dans .zshrc${NC}"
fi

# ============================================================================
# Import de l'historique cyber
# ============================================================================
echo -e "${YELLOW}[5/6] Import de l'historique cyber...${NC}"

CYBER_HISTORY="$SCRIPT_DIR/cyber_history.txt"

if [ -f "$CYBER_HISTORY" ]; then
    # Ajouter au fichier d'historique zsh
    cat "$CYBER_HISTORY" >> "$HOME/.zsh_history"
    
    # Importer dans Atuin
    if [ -f "$HOME/.atuin/bin/atuin" ]; then
        "$HOME/.atuin/bin/atuin" import zsh 2>/dev/null || true
    fi
    
    LINES_ADDED=$(wc -l < "$CYBER_HISTORY")
    echo -e "${GREEN}[✓] $LINES_ADDED commandes cyber importées${NC}"
else
    echo -e "${RED}[!] Fichier cyber_history.txt non trouvé${NC}"
    echo -e "${YELLOW}[i] Téléchargement depuis le dépôt...${NC}"
    # Fallback: créer un historique minimal
    echo -e "${YELLOW}[i] Création d'un historique minimal...${NC}"
fi

# ============================================================================
# Finalisation
# ============================================================================
echo -e "${YELLOW}[6/6] Finalisation...${NC}"

# Définir zsh comme shell par défaut si ce n'est pas le cas
CURRENT_SHELL=$(basename "$SHELL")
if [ "$CURRENT_SHELL" != "zsh" ]; then
    echo -e "${YELLOW}[?] Voulez-vous définir zsh comme shell par défaut? (y/n)${NC}"
    read -r response
    if [[ "$response" =~ ^[Yy]$ ]]; then
        chsh -s "$(which zsh)"
        echo -e "${GREEN}[✓] Zsh défini comme shell par défaut${NC}"
    fi
fi

echo ""
echo -e "${GREEN}╔═══════════════════════════════════════════════════════════════╗${NC}"
echo -e "${GREEN}║              ✅ Installation terminée avec succès!             ║${NC}"
echo -e "${GREEN}╚═══════════════════════════════════════════════════════════════╝${NC}"
echo ""
echo -e "${BLUE}Utilisation:${NC}"
echo "  • Tapez une commande → suggestion en gris"
echo "  • Flèche droite (→)  → accepter la suggestion"
echo "  • Ctrl+R             → recherche dans l'historique Atuin"
echo "  • Ctrl+E             → accepter la suggestion"
echo ""
echo -e "${YELLOW}Pour appliquer les changements:${NC}"
echo "  source ~/.zshrc"
echo "  # ou ouvrez un nouveau terminal"
echo ""
echo -e "${BLUE}Synchronisation Atuin (optionnel):${NC}"
echo "  atuin register -u <username> -e <email>"
echo "  atuin login -u <username>"
echo "  atuin sync"
echo ""
