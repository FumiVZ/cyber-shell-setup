# 🛡️ Cyber Shell Setup

Installation automatique d'un environnement shell optimisé pour la cybersécurité.

## Fonctionnalités

- **Atuin** - Historique de commandes intelligent avec synchronisation cloud
- **zsh-autosuggestions** - Suggestions en temps réel basées sur l'historique
- **400+ commandes cyber** - Pré-configurées avec commentaires en français

## Installation rapide

```bash
git clone https://github.com/VOTRE_USER/cyber-shell-setup.git
cd cyber-shell-setup
./install.sh
```

Ou en une ligne :
```bash
curl -sSL https://raw.githubusercontent.com/VOTRE_USER/cyber-shell-setup/main/install.sh | bash
```

## Utilisation

### Autosuggestions
Quand vous tapez une commande, des suggestions apparaissent en gris :

```
$ nmap -sC -sV -oN scan.txt 10.10.10.1 # scan nmap standard avec scripts et versions
       ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
       suggestion basée sur l'historique
```

| Raccourci | Action |
|-----------|--------|
| `→` (flèche droite) | Accepter la suggestion |
| `Ctrl+E` | Accepter la suggestion |
| `Alt+F` | Accepter le mot suivant |

### Atuin (recherche avancée)

| Raccourci | Action |
|-----------|--------|
| `Ctrl+R` | Recherche interactive dans l'historique |
| `↑` / `↓` | Navigation dans l'historique |

### Synchronisation Atuin (optionnel)

Pour synchroniser votre historique entre machines :

```bash
# Créer un compte
atuin register -u <username> -e <email>

# Se connecter sur une autre machine
atuin login -u <username>

# Synchroniser
atuin sync
```

## Catégories de commandes incluses

| Catégorie | Exemples |
|-----------|----------|
| Reconnaissance | nmap, masscan, netdiscover |
| Enumération SMB | enum4linux, smbclient, crackmapexec |
| Enumération Web | gobuster, ffuf, nikto, dirsearch |
| Injection SQL | sqlmap |
| Bruteforce | hydra, hashcat, john |
| Shells | reverse shells bash/python/php/powershell |
| Privesc Linux | linpeas, find SUID, sudo -l |
| Privesc Windows | winpeas, PowerUp, accesschk |
| Active Directory | impacket, bloodhound, mimikatz |
| Pivoting | chisel, ssh tunneling, proxychains |
| Forensics | volatility, binwalk |
| OSINT | theHarvester, amass, subfinder |

## Structure des fichiers

```
cyber-shell-setup/
├── install.sh          # Script d'installation
├── uninstall.sh        # Script de désinstallation
├── cyber_history.txt   # Commandes cyber avec commentaires FR
└── README.md           # Ce fichier
```

## Désinstallation

```bash
./uninstall.sh
```

## Prérequis

- Linux ou macOS
- zsh (installé automatiquement si absent)
- curl
- git

## Ajouter vos propres commandes

Ajoutez simplement vos commandes au fichier `cyber_history.txt` avec le format :

```
commande # commentaire en francais
```

Puis relancez l'import :
```bash
cat cyber_history.txt >> ~/.zsh_history
atuin import zsh
```

## Contribuer

Les PR sont les bienvenues ! Ajoutez vos commandes préférées avec des commentaires en français.

## Licence

MIT
