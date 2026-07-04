#!/bin/bash
set -e

IMAGE_NAME="olivejoseph1/devops-build-dev"
TAG="latest"
CONTAINER_NAME="devops-app"

echo "Pulling latest image: $IMAGE_NAME:$TAG"
docker pull $IMAGE_NAME:$TAG

echo "Stopping existing container (if running)..."
docker stop $CONTAINER_NAME || true
docker rm $CONTAINER_NAME || true

echo "Starting new container..."
docker run -d -p 80:80 --name $CONTAINER_NAME --restart unless-stopped $IMAGE_NAME:$TAG

echo "Deployment complete. Container status:"
docker ps --filter "name=$CONTAINER_NAME"
