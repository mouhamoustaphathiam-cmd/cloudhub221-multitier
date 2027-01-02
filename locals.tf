locals {
  vpc_cidr = "10.20.0.0/16"
  azs      = slice(data.aws_availability_zones.azs.names, 0, 2)

  cidrs_publics = [for i, _ in local.azs : cidrsubnet(local.vpc_cidr, 8, i)]
  cidrs_prives  = [for i, _ in local.azs : cidrsubnet(local.vpc_cidr, 8, i + 10)]
  prefixe       = "cloudhub221-${var.environnement}"

}