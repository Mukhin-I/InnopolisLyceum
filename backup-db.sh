#!/bin/bash

echo "=== Starting database backup script ==="
echo "Current directory: $(pwd)"
echo "Contents of /backups:"
ls -la /backups

# Создаем имя файла бэкапа с текущей датой и временем
BACKUP_FILE="/backups/backup_$(date +%Y%m%d_%H%M%S).backup"
echo "Will create backup file: $BACKUP_FILE"

# Создаем бэкап
echo "Creating backup..."
pg_dump -h db -U postgres -Fc innopolis_lyceum > "$BACKUP_FILE"
echo "Backup created successfully"

# Удаляем старые бэкапы, оставляя только последние 5
echo "Cleaning up old backups..."
ls -t /backups/*.backup | tail -n +6 | xargs -r rm
echo "Old backups cleaned up"

echo "=== Backup completed ===" 