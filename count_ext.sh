#!/bin/bash

# Vérifier qu'on a bien 2 arguments
if [ $# -ne 2 ]; then
    echo "Usage: $0 <extension> <répertoire>"
    echo "Exemple: $0 .txt /home/user/documents"
    exit 1
fi

# Ajouter automatiquement un point si oublié
if [[ "$EXT" != .* ]]; then
    EXT=".$EXT"
    echo "⚠️  Extension corrigée en : $EXT"
fi
EXT="$1"
DIR="$2"

# Vérifier que le répertoire existe
if [ ! -d "$DIR" ]; then
    echo "Erreur : Le répertoire '$DIR' n'existe pas"
    exit 1
fi

# Compter dans tout l'arborescence (récursif)
count=$(find "$DIR" -type f -name "*$EXT" | wc -l)

echo "Dans le répertoire : $DIR"
echo "Fichiers avec l'extension '$EXT' : $count"
