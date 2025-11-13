#!/bin/bash

BACKUP_DIR=~/tp-admin/sauvegardes
LOG_FILE=~/tp-admin/logs/sauvegarde.log
DATE=$(date +%Y-%m-%d)
BACKUP_FILE="$BACKUP_DIR/backup-$DATE.tar.gz"

mkdir -p "$BACKUP_DIR"

tar -czf "$BACKUP_FILE" /etc 2>>"$LOG_FILE"

if [ $? -eq 0 ]; then
    echo "[$(date)] Sauvegarde réussie : $BACKUP_FILE" >> "$LOG_FILE"
else
    echo "[$(date)] ERREUR lors de la sauvegarde !" >> "$LOG_FILE"
fi

find "$BACKUP_DIR" -type f -mtime +7 -name "*.tar.gz" -exec rm -f {} \; \
    -exec echo "[$(date)] Ancienne sauvegarde supprimée : {}" >> "$LOG_FILE" \;

echo "[$(date)] Script terminé." >> "$LOG_FILE"