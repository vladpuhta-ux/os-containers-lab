FROM python:3.11-slim

RUN apt-get update && apt-get install -y --no-install-recommends \
    build-essential \
    netcat-openbsd \
    && rm -rf /var/lib/apt/lists/*

WORKDIR /app

COPY requirements.txt /app/requirements.txt
RUN pip install --upgrade pip && pip install -r /app/requirements.txt

COPY . /app
RUN chmod +x /app/wait-for-db.sh

EXPOSE 8000

CMD ["sh", "-c", "./wait-for-db.sh && python manage.py runserver 0.0.0.0:8000"]

