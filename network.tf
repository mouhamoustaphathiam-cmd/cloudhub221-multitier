module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "6.9.0"
  name    = join("-", ["cloudhub221", var.environnement])
  tags = {
    environnement = var.environnement
  }
  cidr               = "10.20.0.0/16"
  azs                = ["us-east-1a", "us-east-1b"]
  private_subnets    = ["10.20.1.0/24", "10.20.2.0/24"]
  public_subnets     = ["10.20.101.0/24", "10.20.102.0/24"]
  enable_nat_gateway = false

}
