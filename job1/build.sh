#!/bin/bash
set -e


build=$(buildah from docker.io/library/alpine:3.22)
buildah copy $build site/ /site
buildah run $build -- chmod -R a+rX,go-w /site

final=$(buildah from docker.io/nginxinc/nginx-unprivileged:1.28-alpine)
buildah copy --from $build $final /site /usr/share/nginx/html
buildah config --user 101 --port 8080 $final
buildah commit $final monapp:1.0-script

buildah rm $build $final
