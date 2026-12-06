#!/usr/bin/env bash
set -euo pipefail

IMAGE_NAME="pepesan/mi-ubuntu-resolute-kasm-desktop"
IMAGE_TAG="1.2"

docker image inspect "${IMAGE_NAME}:${IMAGE_TAG}" >/dev/null
docker push "${IMAGE_NAME}:${IMAGE_TAG}"
docker tag "${IMAGE_NAME}:${IMAGE_TAG}" "${IMAGE_NAME}:latest"
docker push "${IMAGE_NAME}:latest"

echo "Publicadas ${IMAGE_NAME}:${IMAGE_TAG} y ${IMAGE_NAME}:latest"
