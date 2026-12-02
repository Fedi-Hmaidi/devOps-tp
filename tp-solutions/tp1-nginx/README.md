# TP1 - NGINX Deployment and Services

Apply the resources to the Minikube context:

```bash
kubectl apply -f deployment.yaml -f services.yaml
kubectl rollout status deployment/nginx-deployment
kubectl get deployments,pods,services -l app=nginx
```

The ClusterIP service is internal. Open the NodePort service with:

```bash
minikube service nginx-nodeport
```

Minikube maps the service's fixed NodePort `30080` to the NGINX welcome page.
To remove only this TP's resources, run
`kubectl delete -f services.yaml -f deployment.yaml`.

Screenshots: [NGINX running on Minikube](screenshots/tp1-nginx.png) and
[terminal verification](screenshots/tp1-terminal.png).
