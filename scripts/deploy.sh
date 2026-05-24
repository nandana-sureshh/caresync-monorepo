#!/usr/bin/env bash
# Deploy full CareSync stack to EKS
# Usage: ./scripts/deploy.sh [TAG]
set -euo pipefail
TAG="${1:-latest}"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
HELM_DIR="$(dirname "$SCRIPT_DIR")/helm"
echo "Deploying CareSync to EKS — tag: $TAG"
echo "[1/7] caresync-config (namespace + ConfigMap + Secret)"
helm upgrade --install caresync-config "$HELM_DIR/caresync-config" --wait --timeout 60s
echo "[2/7] auth-service"
helm upgrade --install caresync-auth "$HELM_DIR/auth" --namespace caresync --set image.tag="$TAG" --wait --timeout 120s
echo "[3/7] patient-service"
helm upgrade --install caresync-patient "$HELM_DIR/patient" --namespace caresync --set image.tag="$TAG" --wait --timeout 120s
echo "[4/7] doctor-service"
helm upgrade --install caresync-doctor "$HELM_DIR/doctor" --namespace caresync --set image.tag="$TAG" --wait --timeout 120s
echo "[5/7] appointment-service"
helm upgrade --install caresync-appointment "$HELM_DIR/appointment" --namespace caresync --set image.tag="$TAG" --wait --timeout 120s
echo "[6/7] frontend"
helm upgrade --install caresync-frontend "$HELM_DIR/frontend" --namespace caresync --set image.tag="$TAG" --wait --timeout 120s
echo "[7/7] ingress (creates ALB)"
helm upgrade --install caresync-ingress "$HELM_DIR/ingress" --namespace caresync --wait --timeout 180s
echo "Deployment complete!"
echo "ALB DNS:"
kubectl get ingress caresync-ingress -n caresync -o jsonpath='{.status.loadBalancer.ingress[0].hostname}' 2>/dev/null && echo ""
