#!/bin/bash

# Создаем имя файла бэкапа с текущей датой и временем
BACKUP_FILE="/backups/backup_$(date +%Y%m%d_%H%M%S).backup"

# Создаем бэкап
echo "Creating backup: $BACKUP_FILE"
pg_dump -h db -U postgres -Fc innopolis_lyceum > "$BACKUP_FILE"

# Удаляем старые бэкапы, оставляя только последние 5
echo "Cleaning up old backups..."
ls -t /backups/*.backup | tail -n +6 | xargs -r rm

echo "Backup completed" 