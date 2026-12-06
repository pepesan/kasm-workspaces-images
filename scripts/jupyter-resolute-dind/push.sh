#!/usr/bin/env bash
set -euo pipefail

IMAGE="pepesan/mi-ubuntu-resolute-kasm-jupyter-dind:1.5"
echo "Publicando ${IMAGE} en Docker Hub"
docker push "${IMAGE}"
docker tag "${IMAGE}" "pepesan/mi-ubuntu-resolute-kasm-jupyter-dind:latest"
docker push "pepesan/mi-ubuntu-resolute-kasm-jupyter-dind:latest"
