output "vpc_id" {
  description = "ID du virtual network"
  value       = module.vpc.vpc_id
}

output "sous_reseaux_publics" {
  description = "Les sous reseaux publiques"
  value       = module.vpc.public_subnets
}
output "sous_reseaux_prives" {
  description = "Les sous reseaux prives"
  value       = module.vpc.private_subnets
}