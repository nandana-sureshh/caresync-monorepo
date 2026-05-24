#!/usr/bin/env bash
# Destroy all CareSync resources from EKS
set -euo pipefail
echo "WARNING: This removes all CareSync resources!"
read -rp "Type 'yes' to confirm: " CONFIRM
[[ "$CONFIRM" != "yes" ]] && echo "Aborted." && exit 0
for release in caresync-ingress caresync-frontend caresync-appointment caresync-doctor caresync-patient caresync-auth caresync-config; do
  helm uninstall "$release" --namespace caresync 2>/dev/null && echo "Removed $release" || echo "Not found: $release"
done
kubectl delete namespace caresync --ignore-not-found=true
echo "Stack destroyed."
