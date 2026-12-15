#!/bin/bash
# Réseaux : frontend (exposé) et backend (interne, sans Internet)
podman network create frontend
podman network create --internal backend

# Base de données : uniquement sur backend, aucun port publié
podman run -d --name db --network backend \
  --secret db_password \
  -e POSTGRES_PASSWORD_FILE=/run/secrets/db_password \
  docker.io/library/postgres:17-alpine

# Adminer : sur les deux réseaux, seul point d'entrée exposé
podman run -d --name adminer \
  --network frontend --network backend \
  -p 8081:8080 \
  docker.io/library/adminer
