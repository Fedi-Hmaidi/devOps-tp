terraform {
  required_version = ">= 1.5"

  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.25"
    }
  }
}

provider "kubernetes" {
  config_path    = "${path.module}/kind-kubeconfig.yaml"
  config_context = "kind-tp5-tf-lab"
}

resource "kubernetes_deployment" "web" {
  metadata {
    name = "nginx"
    labels = {
      app = "nginx"
    }
  }

  spec {
    replicas = 2

    selector {
      match_labels = {
        app = "nginx"
      }
    }

    template {
      metadata {
        labels = {
          app = "nginx"
        }
      }

      spec {
        container {
          image = "nginx:1.27-alpine"
          name  = "nginx"

          port {
            container_port = 80
          }
        }
      }
    }
  }
}
