# TP5 - Terraform

Requirements: Terraform 1.5+, Docker, kubectl and kind. Each exercise is
isolated in its own directory. Run `terraform init`, `terraform plan`, then
`terraform apply` in the relevant directory. Follow the lab-specific
instructions below to test and clean up.

1. `01-hello-world`: creates `hello.txt` with the local provider.
2. `02-docker-nginx`: creates an NGINX container on `localhost:8080`.
3. `03-kind-k8s`: creates a dedicated kind cluster and deploys two NGINX pods.
4. `04-modules`: uses a local module to create `index.html`.
5. `05-state-backend`: writes Terraform state to the sibling `shared-state/`
   directory.

The `03-kind-k8s` exercise uses its own generated kubeconfig and unique cluster
name so existing Kubernetes clusters and contexts are not changed. The
handout's final `docker system prune -f` is intentionally not used: it could
remove unrelated Docker data. Clean up only the resources created by the lab
with the documented `terraform destroy` and `kind delete cluster` commands.

Screenshots: [Terraform-managed NGINX container running](screenshots/tp5-terraform-nginx.png)
and [terminal verification](screenshots/tp5-terminal.png).

### TP5 run commands

```bash
# 01 - local file
cd 01-hello-world
terraform init && terraform plan && terraform apply

# 02 - Docker NGINX
cd ../02-docker-nginx
terraform init && terraform apply
curl http://localhost:8080

# 03 - kind (creates a dedicated cluster and kubeconfig)
cd ../03-kind-k8s
kind create cluster --name tp5-tf-lab --kubeconfig ./kind-kubeconfig.yaml
terraform init && terraform apply
kubectl --kubeconfig ./kind-kubeconfig.yaml get deployments,pods

# 04 - reusable module
cd ../04-modules
terraform init && terraform apply
cat index.html

# 05 - local shared state
cd ../05-state-backend
terraform init && terraform apply
terraform output pet_name
```

For cleanup, run `terraform destroy` in the matching exercise directory.
After cleaning up exercise 03, run
`kind delete cluster --name tp5-tf-lab`.
