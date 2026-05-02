#!/bin/bash

# Récupérer le nom du script lui-même
SCRIPT_NAME="$0"
BACKUP_DIR="$HOME/lab12/backup"
DATE=$(date +%Y%m%d_%H%M%S)

# Créer le dossier backup s'il n'existe pas
mkdir -p "$BACKUP_DIR"

# Choisir l'archiveur (ici tar)
tar -czf "$BACKUP_DIR/backup_self_$DATE.tar.gz" "$SCRIPT_NAME"

# Vérifier si la sauvegarde a réussi
if [ -f "$BACKUP_DIR/backup_self_$DATE.tar.gz" ]; then
    echo "✅ Sauvegarde réussie : $BACKUP_DIR/backup_self_$DATE.tar.gz"
else
    echo "❌ Erreur lors de la sauvegarde"
fi
