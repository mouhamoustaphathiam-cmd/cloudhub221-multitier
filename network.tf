module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "6.9.0"
  name    = join("-", ["cloudhub221", var.environnement])
  tags = {
    environnement = var.environnement
  }
  cidr               = local.vpc_cidr
  azs                = ["us-east-1a", "us-east-1b"]
  private_subnets    = local.cidrs_prives
  public_subnets     = local.cidrs_publics
  enable_nat_gateway = false

}
data "aws_availability_zones" "azs" {
  state = "available"
}