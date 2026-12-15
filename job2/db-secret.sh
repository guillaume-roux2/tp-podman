#!/bin/bash
# Crée le secret de la base (saisi au clavier, jamais écrit en clair)
read -s -p "Mot de passe de la base : " PASS; echo
printf '%s' "$PASS" | podman secret create db_password -
unset PASS

# Lance PostgreSQL : le mot de passe est lu dans /run/secrets/db_password
podman run -d --name db \
  --secret db_password \
  -e POSTGRES_PASSWORD_FILE=/run/secrets/db_password \
  docker.io/library/postgres:17-alpine
