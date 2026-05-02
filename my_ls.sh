#!/bin/bash

TARGET="${1:-.}"

if [ ! -d "$TARGET" ]; then
    echo "Erreur : $TARGET n'est pas un répertoire"
    exit 1
fi

echo "Contenu de : $TARGET"
echo "============================================="
printf "%-10s %-10s %-30s\n" "DROITS" "TYPE" "NOM"
echo "============================================="

for item in "$TARGET"/* "$TARGET"/.*; do
    # Ignorer . et ..
    if [ "$(basename "$item")" = "." ] || [ "$(basename "$item")" = ".." ]; then
        continue
    fi
    # ... reste du code
done
        
        # Récupérer les droits (rwx) avec stat (Linux)
        if command -v stat &> /dev/null; then
            rights=$(stat -c "%A" "$item" 2>/dev/null | cut -c2-10)
        else
            # Fallback : test manuel
            rights=""
            [ -r "$item" ] && rights="${rights}r" || rights="${rights}-"
            [ -w "$item" ] && rights="${rights}w" || rights="${rights}-"
            [ -x "$item" ] && rights="${rights}x" || rights="${rights}-"
        fi
        
        # Déterminer le type
        if [ -d "$item" ]; then
            type_str="REPERTOIRE"
        elif [ -f "$item" ]; then
            type_str="FICHIER"
        elif [ -L "$item" ]; then
            type_str="LIEN"
        else
            type_str="AUTRE"
        fi
        
        printf "%-10s %-10s %-30s\n" "$rights" "$type_str" "$name"
    fi
done
