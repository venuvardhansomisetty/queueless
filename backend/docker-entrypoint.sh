#!/bin/sh
set -e

if [ -z "$DB_URL" ]; then
  if [ -n "$DB_HOST" ] && [ -n "$DB_NAME" ]; then
    export DB_URL="jdbc:postgresql://${DB_HOST}:${DB_PORT:-5432}/${DB_NAME}"
  elif [ -n "$DATABASE_URL" ]; then
    clean_url="${DATABASE_URL#postgres://}"
    clean_url="${clean_url#postgresql://}"
    creds="${clean_url%%@*}"
    host_db="${clean_url#*@}"
    if [ "$creds" != "$clean_url" ]; then
      export DB_USERNAME="${DB_USERNAME:-${creds%%:*}}"
      export DB_PASSWORD="${DB_PASSWORD:-${creds#*:}}"
    fi
    host_port="${host_db%%/*}"
    db_name="${host_db#*/}"
    export DB_URL="jdbc:postgresql://${host_port}/${db_name}"
  fi
fi

exec java -jar /app/app.jar
