#!/bin/bash

echo "=== Starting database initialization script ==="

# Ждем, пока PostgreSQL будет готов
echo "Waiting for PostgreSQL to be ready..."
while ! PGPASSWORD=$DB_PASSWORD pg_isready -h db -U $DB_USER; do
    echo "PostgreSQL is not ready yet..."
    sleep 1
done
echo "PostgreSQL is ready!"

# Создаем базу данных, если она не существует
echo "Checking if database exists..."
PGPASSWORD=$DB_PASSWORD psql -h db -U $DB_USER -tc "SELECT 1 FROM pg_database WHERE datname = '$DB_NAME'" | grep -q 1 || PGPASSWORD=$DB_PASSWORD psql -h db -U $DB_USER -c "CREATE DATABASE $DB_NAME"
echo "Database check completed"

# Находим последний бэкап
echo "Looking for latest backup..."
echo "Contents of /backups:"
ls -la /backups

# Сначала ищем SQL-дамп
LATEST_SQL=$(ls -t /backups/*.sql 2>/dev/null | head -n1)
if [ -n "$LATEST_SQL" ]; then
    echo "Found SQL dump: $LATEST_SQL"
    echo "Restoring from SQL dump..."
    PGPASSWORD=$DB_PASSWORD psql -h db -U $DB_USER -d $DB_NAME -f "$LATEST_SQL"
    if [ $? -eq 0 ]; then
        echo "SQL dump restoration completed successfully"
    else
        echo "Error restoring SQL dump"
        exit 1
    fi
else
    # Если SQL-дамп не найден, ищем бэкап
    LATEST_BACKUP=$(ls -t /backups/*.backup 2>/dev/null | head -n1)
    if [ -n "$LATEST_BACKUP" ]; then
        echo "Found backup: $LATEST_BACKUP"
        echo "Restoring from backup..."
        PGPASSWORD=$DB_PASSWORD pg_restore -h db -U $DB_USER --clean -d $DB_NAME "$LATEST_BACKUP"
        if [ $? -eq 0 ]; then
            echo "Backup restoration completed successfully"
        else
            echo "Error restoring backup"
            exit 1
        fi
    else
        echo "No backup found, starting with empty database"
    fi
fi

# Создаем новые миграции
echo "Creating new migrations..."
python lyceum/manage.py makemigrations
if [ $? -ne 0 ]; then
    echo "Error creating migrations"
    exit 1
fi

# Применяем миграции
echo "Applying migrations..."
python lyceum/manage.py migrate
if [ $? -ne 0 ]; then
    echo "Error applying migrations"
    exit 1
fi

# Проверяем, что все миграции применены
echo "Checking migration status..."
python lyceum/manage.py showmigrations | grep -q "\[X\]"
if [ $? -eq 0 ]; then
    echo "All migrations have been applied successfully"
else
    echo "Warning: Some migrations might not be applied"
    python lyceum/manage.py showmigrations
    exit 1
fi

echo "=== Database initialization completed ==="