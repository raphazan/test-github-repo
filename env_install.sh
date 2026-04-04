#!/usr/bin/env bash

# ==============================
# env_install.sh
# Script d'installation d'un environnement de dev
# ==============================

# --------
# Pretty print : affiche un message proprement
# --------
pretty_print() {
  printf "\n==============================\n"
  printf "%s\n" "$1"
  printf "==============================\n\n"
}

# --------
# Détection du système
# --------
detect_os() {
  if [[ "$OSTYPE" == "darwin"* ]]; then
    echo "macos"
  elif [[ "$OSTYPE" == "linux-gnu"* ]]; then
    echo "linux"
  else
    echo "unknown"
  fi
}

# --------
# Vérifier Python
# --------
check_python() {
  if command -v python3 >/dev/null 2>&1; then
    pretty_print "Python est déjà installé ✅"
    python3 --version
  else
    pretty_print "Python n'est pas installé. Installation en cours..."
    if [[ "$OS" == "macos" ]]; then
      brew install python
    elif [[ "$OS" == "linux" ]]; then
      sudo apt update && sudo apt install -y python3
    else
      pretty_print "Système non supporté pour l'installation automatique."
      exit 1
    fi
  fi
}

# --------
# Vérifier pip
# --------
check_pip() {
  if command -v pip3 >/dev/null 2>&1; then
    pretty_print "pip est disponible ✅"
    pip3 --version
  else
    pretty_print "pip n'est pas trouvé. Tentative de réparation..."
    python3 -m ensurepip --upgrade
  fi
}

# --------
# Installer Jupyter
# --------
install_jupyter() {
  pretty_print "Installation de Jupyter Notebook..."
  pip3 install --upgrade pip
  pip3 install notebook
}

# --------
# Health check macOS
# --------
macos_health_check() {
  if [[ "$OS" == "macos" ]]; then
    pretty_print "Vérification Homebrew (brew doctor)..."
    brew doctor
  fi
}

# ==============================
# MAIN
# ==============================

pretty_print "Démarrage du script d'installation 🚀"

OS=$(detect_os)
pretty_print "Système détecté : $OS"

check_python
check_pip
install_jupyter
macos_health_check

pretty_print "Installation terminée 🎉"


