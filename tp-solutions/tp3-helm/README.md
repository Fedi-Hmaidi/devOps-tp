# TP3 - Helm

The handout's Bitnami repository steps are:

```bash
helm repo add bitnami https://charts.bitnami.com/bitnami
helm repo update
helm search repo nginx
helm show values bitnami/nginx
```

This TP includes a small chart written from scratch. It creates an NGINX
Deployment and ClusterIP Service and mounts a ConfigMap as the welcome page.

```bash
helm lint ./mychart
helm template my-app ./mychart
helm install my-app ./mychart
kubectl rollout status deployment/my-app-app
kubectl port-forward service/my-app-service 18083:80
```

Open `http://localhost:18083/` while port-forward is running. To exercise a
values-based update and rollback:

```bash
helm upgrade my-app ./mychart -f prod-values.yaml
helm history my-app
helm rollback my-app 1
helm uninstall my-app
```

The supplied handout also demonstrates the Bitnami repository. Its repository
and chart availability can change; the local chart above is self-contained
and is the reproducible part of this submission.

Screenshots: [NGINX page rendered by the Helm release](screenshots/tp3-helm-nginx.png)
and [terminal verification](screenshots/tp3-terminal.png).
