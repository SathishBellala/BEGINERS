output "vm_instance_ids" {
  value = [for i in module.vm : i.instance_id]
}

output "vm_public_ips" {
  value = [for i in module.vm : i.public_ip]
}

output "vpc_id" {
  value = module.vpc.vpc_id
}

output "internet_gateway_id" {
  value = module.vpc.internet_gateway_id
}

# output "private_subnet_ids" {
#   value = [
#     module.private_subnet_1.subnet_id,
#     module.private_subnet_2.subnet_id,
#   ]
# }

# output "database_subnet_ids" {
#   value = [
#     module.database_subnet_1.subnet_id,
#     module.database_subnet_2.subnet_id,
#   ]
# }

# output "nat_gateway_id" {
#   description = "NAT Gateway ID from the module"
#   value       = module.vpc.nat_gateway_id
# }

# output "db_subnet_group_name" {
#   description = "DB Subnet Group Name from the module"
#   value       = module.vpc.db_subnet_group_name
# }