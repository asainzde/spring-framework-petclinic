#!/bin/bash
set -e

IMAGE="agenticenvironment.azurecr.io/petclinic:latest"
ACR_NAME="agenticenvironment"

echo "Logging in to Azure Container Registry: $ACR_NAME"
az acr login --name "$ACR_NAME"

echo "Building Docker image: $IMAGE"
docker build -t "$IMAGE" .

echo "Pushing Docker image: $IMAGE"
docker push "$IMAGE"

echo "Done."
