#!/bin/bash

echo "=== Starting database initialization script ==="
echo "Current directory: $(pwd)"
echo "Contents of /backups:"
ls -la /backups

# Ждем, пока PostgreSQL будет готов
echo "Waiting for PostgreSQL to be ready..."
while ! pg_isready -h db -U postgres; do
    echo "PostgreSQL is not ready yet..."
    sleep 1
done
echo "PostgreSQL is ready!"

# Создаем базу данных, если она не существует
echo "Checking if database exists..."
psql -h db -U postgres -tc "SELECT 1 FROM pg_database WHERE datname = 'innopolis_lyceum'" | grep -q 1 || psql -h db -U postgres -c "CREATE DATABASE innopolis_lyceum"
echo "Database check completed"

# Находим последний бэкап
echo "Looking for latest backup..."
LATEST_BACKUP=$(ls -t /backups/*.backup | head -n1)

if [ -n "$LATEST_BACKUP" ]; then
    echo "Found backup: $LATEST_BACKUP"
    echo "Restoring from backup..."
    pg_restore -h db -U postgres --clean -d innopolis_lyceum "$LATEST_BACKUP"
    echo "Backup restoration completed"
else
    echo "No backup found, starting with empty database"
fi

# Устанавливаем необходимые пакеты для Django
echo "Installing required packages..."
apk add --no-cache python3 py3-pip

# Копируем проект Django
echo "Copying Django project..."
cp -r /app/lyceum /lyceum

# Проверяем наличие новых миграций
echo "Checking for new migrations..."
cd /lyceum && python3 manage.py makemigrations

# Применяем миграции
echo "Applying migrations..."
cd /lyceum && python3 manage.py migrate

echo "=== Database initialization completed ===" 