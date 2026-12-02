# TP4 - ConfigMaps and Secrets

The chart demonstrates three ways to provide configuration to a pod:
environment variables, mounted files, and command arguments. Its secret
values are dummy classroom examples only.

```bash
helm lint ./tp-config
helm template tp-config ./tp-config
helm install tp-config ./tp-config
kubectl rollout status deployment/tp-config-env
kubectl rollout status deployment/tp-config-volume
kubectl rollout status deployment/tp-config-args
kubectl logs deployment/tp-config-env
kubectl logs deployment/tp-config-volume
kubectl logs deployment/tp-config-args
kubectl get configmap tp-config-config
kubectl get secret tp-config-secret
```

To verify a demo value without printing the whole Secret:

```bash
kubectl get secret tp-config-secret \
  -o jsonpath='{.data.username}' | base64 --decode
echo
```

Remove the release with `helm uninstall tp-config`.

Screenshot: [terminal output for all ConfigMap and Secret injection methods](screenshots/tp4-terminal.png).
