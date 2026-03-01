terraform {
  required_providers {
    null = {
      source = "hashicorp/null"
    }
  }
}

provider "null" {}

# Start Minikube Cluster
resource "null_resource" "start_minikube" {
  provisioner "local-exec" {
    command = <<EOT
      minikube start --driver=docker --memory=4096 --cpus=2
    EOT
  }
}

# Enable Ingress Addon
resource "null_resource" "enable_ingress" {
  depends_on = [null_resource.start_minikube]

  provisioner "local-exec" {
    command = "minikube addons enable ingress"
  }
}

# Enable Metrics Server
resource "null_resource" "enable_metrics" {
  depends_on = [null_resource.start_minikube]

  provisioner "local-exec" {
    command = "minikube addons enable metrics-server"
  }
}
