#!/bin/bash
cd "$(dirname "$0")"
clear
echo "==================================="
echo "  SMHAGRI - Lancement du site web"
echo "==================================="
echo ""
if [ ! -f "index.html" ]; then
    echo "Erreur : index.html non trouve"
    read -p "Appuyez sur Entree pour fermer..."
    exit 1
fi
echo "index.html trouve"
echo ""
if command -v python3 &> /dev/null; then
    echo "Python3 detecte"
    echo ""
    echo "Serveur lance sur http://localhost:8000"
    echo "Appuyez sur Ctrl+C pour arreter"
    echo ""
    (sleep 2 && open http://localhost:8000) &
    python3 -m http.server 8000
else
    echo "Python non installe"
    read -p "Appuyez sur Entree pour fermer..."
fi
