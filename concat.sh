#!/bin/bash

# Dossier contenant vos fichiers txt (mettez . si c'est le dossier courant)
DOSSIER="./mes_fichiers"
FICHIER_SORTIE="fichier_fusionne.csv"

# Vérifier s'il y a des fichiers .txt dans le dossier
if ls $DOSSIER/*.txt 1> /dev/null 2>&1; then
    echo "Début de la concaténation..."
    
    # Choisissez la ligne qui correspond à votre besoin.
    # Ici, l'exemple utilise awk pour ne garder l'en-tête qu'une seule fois :
    awk 'NR==1 || FNR!=1' $DOSSIER/*.txt > $FICHIER_SORTIE
    
    echo "Concaténation terminée ! Le fichier $FICHIER_SORTIE a été créé."
else
    echo "Erreur : Aucun fichier .txt trouvé dans le dossier $DOSSIER."
fi
