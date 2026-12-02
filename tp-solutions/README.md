# TP DevOps - solutions and evidence

This folder contains runnable solutions for the five supplied lab documents.
The YAML and Terraform files are kept separate by TP. Each TP folder includes
its own `screenshots/` subfolder with evidence captured from successful runs
on this machine.

## Run order

1. `tp1-nginx`: Kubernetes Deployment, ClusterIP and NodePort.
2. `tp2-ingress`: echo-server, readiness probe, ClusterIP and NGINX Ingress.
3. `tp3-helm`: a custom Helm chart, values, upgrade and rollback.
4. `tp4-configmaps-secrets`: ConfigMap/Secret consumed as environment variables,
   mounted files and command arguments.
5. `tp5-terraform`: local file, Docker, kind, module and local state backend.

TPs 1-4 use the Minikube context. TP5 kind uses a dedicated kubeconfig so it
does not replace the machine's current Kubernetes context. The Terraform
Docker lab uses port 8080; change the host port in its `main.tf` if that port
is already occupied.

The sample username/password in TP4 are classroom-only values, not real
credentials. Helm values containing secrets are plaintext; do not use this
pattern for production secrets.

See each TP's README for commands and verification steps. Terraform state,
provider caches, generated HTML and kubeconfig files are excluded by the TP5
`.gitignore`; recreate them by following the documented commands.
