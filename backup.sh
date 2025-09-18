#!/bin/bash

DATE=$(date +%F_%H-%M)
BACKUP_DIR="./backups"
FILENAME="$BACKUP_DIR/maarchcourrier_backup_$DATE.sql"

mkdir -p $BACKUP_DIR

docker exec maarch_db pg_dump -U maarch maarchcourrier > "$FILENAME"

echo "✅ Sauvegarde PostgreSQL terminée : $FILENAME"

