#!/usr/bin/env bash
# Usage: ./scripts/deploy.sh <environment> <image-tag>
set -euo pipefail

ENV="${1:?environment required (dev|staging|prod)}"
TAG="${2:?image tag required}"

echo "Deploying enterprise-app:${TAG} to ${ENV}..."
helm upgrade --install enterprise-app ./helm/enterprise-app \
  --namespace enterprise --create-namespace \
  --set image.tag="${TAG}" \
  --set env.APP_ENV="${ENV}"

kubectl rollout status deployment/enterprise-app -n enterprise --timeout=120s
echo "Deploy complete."
