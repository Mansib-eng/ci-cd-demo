#!/usr/bin/env bash
set -e

CONTAINER_NAME="${1:-ci-cd-demo-app}"

echo "🔍 Checking Docker container '${CONTAINER_NAME}' status..."

CID=$(docker ps --filter "name=${CONTAINER_NAME}" --format "{{.ID}}")

if [ -z "$CID" ]; then
  echo "❌ Container '${CONTAINER_NAME}' is NOT running."
  exit 1
fi

echo "✅ Container '${CONTAINER_NAME}' is running (ID: ${CID})."
echo "🌡  Checking /health endpoint from inside the container..."

# Run curl *inside* the container so we don't care about host networking
docker exec "$CID" curl -fsS http://localhost:5000/health

echo
echo "✅ Health endpoint is reachable and returned 2xx."
