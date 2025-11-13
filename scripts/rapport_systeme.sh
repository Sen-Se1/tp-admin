#!/bin/bash

RAPPORTS_DIR="~/tp-admin/rapports"
DATE=$(date '+%Y-%m-%d')
RAPPORT_FILE="$RAPPORTS_DIR/rapport-$DATE.txt"

if [ ! -d "$RAPPORTS_DIR" ]; then
    mkdir -p "$RAPPORTS_DIR"
fi

{
    echo "=== RAPPORT SYSTÈME - $DATE ==="
    echo ""
    
    echo "=== UTILISATION CPU ==="
    echo "Moyenne de charge:"
    cat /proc/loadavg
    echo ""
    
    echo "=== ESPACE DISQUE ==="
    df -h
    echo ""
    
    echo "=== MÉMOIRE ==="
    free -h
    echo ""
    
    echo "=== 5 DERNIERS UTILISATEURS CONNECTÉS ==="
    last -n 5
    echo ""
    
    echo "=== PROCESSUS LES PLUS GOURMANDS EN CPU ==="
    ps aux --sort=-%cpu | head -6
    echo ""
    
    echo "Rapport généré le: $(date)"
} > "$RAPPORT_FILE"

echo "Rapport système généré: $RAPPORT_FILE"