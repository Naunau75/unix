#!/bin/bash
# Script pour extraire les adresses IP ayant des erreurs 403

echo "Analyse en cours..."
grep "403" serveur.log | awk '{print $3}' | sort | uniq | sed "s/^/Bloquer l'adresse : /"
echo "Analyse terminée."
