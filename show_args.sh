#!/bin/bash

echo "Nombre total d'arguments : $#"
echo "--- Liste des arguments ---"

# Compteur
count=1

# Boucle sur tous les arguments
for arg in "$@"; do
    echo "Argument $count : $arg"
    ((count++))
done
