#!/usr/bin/env bash
set -euo pipefail

ns=tp-ingress
echo "1. Namespace:"
kubectl get namespace "$ns"
echo "2. Pods:"
kubectl -n "$ns" get pods
echo "3. Service:"
kubectl -n "$ns" get service echo-svc
echo "4. Ingress:"
kubectl -n "$ns" get ingress echo-ingress
echo "5. Ingress address:"
kubectl -n "$ns" get ingress echo-ingress \
  -o jsonpath='{.status.loadBalancer.ingress[0].ip}{"\n"}'
echo "6. DNS (optional):"
if ! getent hosts echo.lab.local; then
  echo "echo.lab.local is not in DNS; use the curl Host-header test in README.md"
fi
