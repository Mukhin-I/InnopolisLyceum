FROM python:3.11-slim

# Устанавливаем рабочую директорию
WORKDIR /app

# Устанавливаем клиент PostgreSQL
RUN apt-get update && apt-get install -y postgresql-client && rm -rf /var/lib/apt/lists/*

# Копируем зависимости и устанавливаем их
COPY requirements.txt .
RUN pip install --upgrade pip \
 && pip install -r requirements.txt

# Копируем весь код
COPY . .

RUN python lyceum/manage.py collectstatic --noinput

# Запускаем dev‑сервер или gunicorn
CMD ["python", "lyceum/manage.py", "runserver", "0.0.0.0:8000"]
# или для продакшена:
# CMD ["gunicorn", "lyceum.lyceum.wsgi:application", "--bind", "0.0.0.0:8000"]
