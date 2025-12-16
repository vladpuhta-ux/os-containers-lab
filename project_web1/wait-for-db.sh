#!/bin/sh

: "${DB_HOST:=db}"
: "${DB_PORT:=3306}"
MAX_RETRIES=30
i=0

echo "Waiting for database at ${DB_HOST}:${DB_PORT}..."

while ! nc -z "${DB_HOST}" "${DB_PORT}"; do
  i=$((i+1))
  if [ $i -ge $MAX_RETRIES ]; then
    echo "Database did not become available in time. Exiting."
    exit 1
  fi
  echo "Waiting... (${i}/${MAX_RETRIES})"
  sleep 2
done

echo "Database is available."
exec "$@"

