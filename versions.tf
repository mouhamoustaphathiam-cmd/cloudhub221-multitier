terraform {
  required_version = ">=1.12"
  required_providers {
    aws   = {
        source = "hashicorp/aws"
        version = "~>6.0" 
    }
    random =  {
        source = "hashicorp/random"
        version = "~>3.6"
    }
  }
  cloud {
    organization = "IaC-Project-Terraform"
    workspaces {
      name = "cloudhub221-multitier-dev"
    }
  }
}