# TP2 - NGINX Ingress

The NGINX Ingress addon must be enabled in Minikube. Apply the namespace
first, then the remaining resources:

```bash
kubectl apply -f 01-namespace.yaml
kubectl apply -f 02-deployment.yaml -f 03-service.yaml -f 04-ingress.yaml
kubectl -n tp-ingress rollout status deployment/echo-server
./05-check.sh
```

Minikube's Ingress address may not be reachable directly on every host. For
a reliable test without editing `/etc/hosts`, forward the controller port:

```bash
kubectl -n ingress-nginx port-forward service/ingress-nginx-controller 18084:80
curl --resolve echo.lab.local:18084:127.0.0.1 http://echo.lab.local:18084/
```

If you want to use the browser, add `<minikube-ip> echo.lab.local` to the
machine's hosts file and start `minikube tunnel`, then open
`http://echo.lab.local/`. The readiness probe uses `/`, which the echo-server
image serves successfully.

To remove only this TP:

```bash
kubectl delete namespace tp-ingress
```

Screenshots: [Echo server reached through the Ingress controller](screenshots/tp2-echo-ingress.png)
and [terminal verification](screenshots/tp2-terminal.png).
