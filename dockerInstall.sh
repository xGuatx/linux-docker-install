#!/bin/bash
set -e

# Choisir le dépôt Docker selon la distribution
. /etc/os-release
case "$ID" in
  ubuntu|debian)
    DOCKER_DISTRO="$ID"
    DOCKER_CODENAME="$VERSION_CODENAME"
    ;;
  *)
    if [ "$ID" != "kali" ] && [[ " $ID_LIKE " != *" debian "* ]]; then
      echo "Distribution non prise en charge : $ID (Debian, Ubuntu ou Kali attendu)" >&2
      exit 1
    fi
    if [ -n "$UBUNTU_CODENAME" ]; then
      # Dérivées d'Ubuntu (Mint, Pop!_OS...)
      DOCKER_DISTRO="ubuntu"
      DOCKER_CODENAME="$UBUNTU_CODENAME"
    else
      # Kali et autres dérivées de Debian
      DOCKER_DISTRO="debian"
      DOCKER_CODENAME="${DEBIAN_CODENAME:-bookworm}"
    fi
    ;;
esac

# Mettre à jour les paquets
sudo apt-get update
sudo apt-get install -y ca-certificates curl

# Ajouter la clé GPG de Docker
sudo install -m 0755 -d /etc/apt/keyrings
sudo curl -fsSL "https://download.docker.com/linux/$DOCKER_DISTRO/gpg" -o /etc/apt/keyrings/docker.asc
sudo chmod a+r /etc/apt/keyrings/docker.asc

# Ajouter le dépôt Docker
echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.asc] https://download.docker.com/linux/$DOCKER_DISTRO \
  $DOCKER_CODENAME stable" | sudo tee /etc/apt/sources.list.d/docker.list > /dev/null

# Mettre à jour les dépôts et installer Docker
sudo apt-get update
sudo apt-get install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

# Vérifier que Docker fonctionne
sudo systemctl enable docker --now
sudo docker --version

