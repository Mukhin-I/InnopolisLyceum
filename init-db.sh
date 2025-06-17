#!/bin/bash

# Ждем, пока PostgreSQL будет готов
echo "Waiting for PostgreSQL to be ready..."
while ! pg_isready -h db -U postgres; do
    sleep 1
done

# Создаем базу данных, если она не существует
psql -h db -U postgres -tc "SELECT 1 FROM pg_database WHERE datname = 'innopolis_lyceum'" | grep -q 1 || psql -h db -U postgres -c "CREATE DATABASE innopolis_lyceum"

# Находим последний бэкап
LATEST_BACKUP=$(ls -t /backups/*.backup | head -n1)

if [ -n "$LATEST_BACKUP" ]; then
    echo "Restoring from backup: $LATEST_BACKUP"
    pg_restore -h db -U postgres --clean -d innopolis_lyceum "$LATEST_BACKUP"
else
    echo "No backup found, starting with empty database"
fi

# Проверяем наличие новых миграций
echo "Checking for new migrations..."
python lyceum/manage.py makemigrations --dry-run

# Применяем миграции
echo "Applying migrations..."
python lyceum/manage.py migrate

echo "Database initialization completed" 