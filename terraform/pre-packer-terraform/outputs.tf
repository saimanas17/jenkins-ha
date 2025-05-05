output "vpc_id" {
  value = module.vpc.vpc_id
}

output "efs_dns" {
  value = module.efs_module.efs_dns
}

output "vpc_private_subnets" {
  value = module.vpc.private_subnets
}

output "vpc_public_subnets" {
  value = module.vpc.public_subnets
}
