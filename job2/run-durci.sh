#!/bin/bash
# Lancement de monapp avec toutes les protections du Job 2.1
podman run -d --name web-durci -p 8080:8080 \
  --cap-drop=ALL \
  --read-only --tmpfs /tmp \
  --security-opt no-new-privileges \
  --memory 128m --pids-limit 100 \
  localhost/monapp:1.0
