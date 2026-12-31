provider "aws" {
  region = "us-east-1"
  default_tags {
    tags = {
      Entreprise       = "CloudHub221"
      Project          = "multitier"
      GereParTerraform = "true"
      Environnement    = var.environnement
    }
  }
}