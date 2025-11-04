#!/bin/bash

IMAGE_NAME=backendsktarjetaclub:latest

echo "🔍 Escaneando imagen con Trivy..."

if command -v trivy &> /dev/null; then
  # Usa el binario si está instalado
  trivy image --severity HIGH,CRITICAL "$IMAGE_NAME"
else
  # Si no está instalado, usa el contenedor
  docker run --rm \
    -v /var/run/docker.sock:/var/run/docker.sock \
    -v $HOME/.cache:/root/.cache \
    aquasec/trivy:latest image --severity HIGH,CRITICAL "$IMAGE_NAME"
fi
