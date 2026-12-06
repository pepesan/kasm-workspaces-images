#!/bin/bash

set -e

# ============================================
# CONFIGURACIÓN - Edita estos valores
# ============================================
DOCKER_USER="pepesan"          # ← Tu username de Docker Hub
IMAGE_NAME="${DOCKER_USER}/mi-ubuntu-resolute-kasm-java-spring-boot-web-dev-dind"
IMAGE_TAG="1.10"
BASE_TAG="1.20"
BASE_IMAGE="pepesan/core-ubuntu-resolute"
DOCKERFILE="dockerfile-kasm-ubuntu-resolute-desktop-java-spring-boot-web-dev-dind"
# Contraseña del usuario de la imagen: NO se guarda en el repo. Exportar antes de construir:
#   export KASM_USER_PASSWORD="..."   (por defecto: sta3war2)
USER_PASSWORD="${KASM_USER_PASSWORD:-sta3war2}"
# ============================================

# Colores
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
RED='\033[0;31m'
NC='\033[0m'

echo -e "${YELLOW}=========================================================${NC}"
echo -e "${YELLOW}  Construyendo imagen Kasm Java Spring Boot Web Dev (Resolute) ${NC}"
echo -e "${YELLOW}=========================================================${NC}"
echo ""
echo -e "  Imagen:     ${GREEN}${IMAGE_NAME}:${IMAGE_TAG}${NC}"
echo -e "  Base:       ${GREEN}${BASE_IMAGE}:${BASE_TAG}${NC}"
echo -e "  Dockerfile: ${GREEN}${DOCKERFILE}${NC}"
echo ""

# Ir a la raíz del proyecto (un nivel arriba de scripts/)
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "${SCRIPT_DIR}/../.."

# Construir
docker build \
  --pull \
  --build-arg BASE_TAG="${BASE_TAG}" \
  --build-arg BASE_IMAGE="${BASE_IMAGE}" \
  --build-arg USER_PASSWORD="${USER_PASSWORD}" \
  -t "${IMAGE_NAME}:${IMAGE_TAG}" \
  -f "${DOCKERFILE}" \
  .

echo ""
echo -e "${GREEN}✔ Imagen construida: ${IMAGE_NAME}:${IMAGE_TAG}${NC}"
