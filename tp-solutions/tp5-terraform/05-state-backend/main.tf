terraform {
  required_version = ">= 1.5"

  backend "local" {
    path = "../shared-state/terraform.tfstate"
  }

  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.6"
    }
  }
}

resource "random_pet" "demo" {
  length    = 2
  separator = "-"
}

output "pet_name" {
  value = random_pet.demo.id
}
