#!/bin/bash

echo "=== Starting database backup ==="

# Создаем имя файла с текущей датой и временем
BACKUP_FILE="/backups/DbBackup_$(date +%Y%m%d_%H%M%S).sql"

echo "Creating SQL dump..."
PGPASSWORD=$DB_PASSWORD pg_dump -h db -U $DB_USER $DB_NAME > "$BACKUP_FILE"

if [ $? -eq 0 ]; then
    echo "Backup completed successfully: $BACKUP_FILE"
else
    echo "Error creating backup"
    exit 1
fi

echo "=== Database backup completed ===" 