# TP Podman

Découverte de Podman (rootless, sans démon) et durcissement de conteneurs.

## Job 1 — Fondamentaux

- **Podman vs Docker** : pas de démon (un `conmon` par conteneur), mode rootless
  (root dans le conteneur = utilisateur normal sur l'hôte).
- **Image durcie** (`job1/Containerfile` et `job1/build.sh`) : build multi-stage,
  base `nginx-unprivileged`, utilisateur non-root (UID 101), port 8080.
- **Pod** : le conteneur infra (`podman-pause`) porte le namespace réseau partagé.
- **podman play kube** (`job1/kube/nginx.yaml`) : manifeste Kubernetes adapté
  (nom d'image complet, image locale, port 8080). Limites : 1 seul réplica, Service ignoré.
