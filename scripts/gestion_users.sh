#!/bin/bash

USERS_FILE=~/tp-admin/users.txt
LOG_FILE=~/tp-admin/logs/gestion_users.log
USERS_DIR="/srv/users"

if [ ! -f "$USERS_FILE" ]; then
    echo "[$(date)] ERREUR : Fichier users.txt introuvable !" >> "$LOG_FILE"
    exit 1
fi

if [ ! -d "$USERS_DIR" ]; then
    sudo mkdir -p "$USERS_DIR"
    echo "[$(date)] Répertoire $USERS_DIR créé" >> "$LOG_FILE"
fi

while IFS= read -r username; do
    if [ -z "$username" ]; then
        continue
    fi
    
    if id "$username" &>/dev/null; then
        echo "[$(date)] Utilisateur $username existe déjà" >> "$LOG_FILE"
    else
        if sudo useradd -m -s /bin/bash "$username"; then
            echo "[$(date)] Utilisateur $username créé avec succès" >> "$LOG_FILE"
            
            user_dir="$USERS_DIR/$username"
            sudo mkdir -p "$user_dir"
            
            sudo chown "$username:$username" "$user_dir"
            sudo chmod 755 "$user_dir"
            
            echo "[$(date)] Répertoire $user_dir créé avec les bons droits" >> "$LOG_FILE"
        else
            echo "[$(date)] ERREUR: Échec de la création de l'utilisateur $username" >> "$LOG_FILE"
        fi
    fi
done < "$USERS_FILE"
echo "[$(date)] Script de gestion des utilisateurs terminé" >> "$LOG_FILE"