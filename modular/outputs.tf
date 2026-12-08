
output "vpc_id" {
  description = "ID of the modular VPC"
  value       = module.vpc.vpc_id
}

output "vpc_cidr" {
  description = "CIDR block of the modular VPC"
  value       = module.vpc.vpc_cidr
}

output "public_subnet_ids" {
  description = "IDs of all public subnets"
  value = {
    for name, subnet in module.public_subnets :
    name => subnet.subnet_id
  }
}

output "private_subnet_ids" {
  description = "IDs of all private subnets"
  value = {
    for name, subnet in module.private_subnets :
    name => subnet.subnet_id
  }
}

output "internet_gateway_id" {
  description = "ID of the Internet Gateway"
  value       = module.networking.internet_gateway_id
}

output "public_route_table_id" {
  description = "ID of the public route table"
  value       = module.networking.public_route_table_id
}
