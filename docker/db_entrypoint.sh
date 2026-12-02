#!/bin/sh
# Reads the database name and credentials from server.conf, so that file stays the single source of truth.
set -e
value() { sed -n "s/.*\"$1\"[[:space:]]*:[[:space:]]*\"\([^\"]*\)\".*/\1/p" /app/server.conf | head -n 1; }
export POSTGRES_DB="$(value database_name)"
export POSTGRES_USER="$(value database_admin_username)"
export POSTGRES_PASSWORD="$(value database_admin_password)"
exec docker-entrypoint.sh postgres
