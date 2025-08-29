output "vpc_id" {
  description = "ID of the created VPC"
  value       = aws_vpc.main.id
}

output "internet_gateway_id" {
  description = "ID of the Internet Gateway"
  value       = aws_internet_gateway.igw.id
}

# output "public_subnet_ids" {
#   description = "List of public subnet IDs"
#   value = [
#     aws_subnet.public_1.id,
#     aws_subnet.public_2.id,
#   ]
# }

# output "private_subnet_ids" {
#   description = "List of private subnet IDs"
#   value = [
#     aws_subnet.private_1.id,
#     aws_subnet.private_2.id,
#   ]
# }

# output "database_subnet_ids" {
#   description = "List of database subnet IDs"
#   value = [
#     aws_subnet.database_1.id,
#     aws_subnet.database_2.id,
#   ]
# }

# output "nat_gateway_id" {
#   description = "ID of the NAT Gateway"
#   value       = aws_nat_gateway.nat_gw.id
# }

# output "nat_eip_allocation_id" {
#   description = "Elastic IP allocation ID for the NAT Gateway"
#   value       = aws_eip.nat_eip.id
# }

# output "db_subnet_group_name" {
#   description = "Name of the DB subnet group"
#   value       = aws_db_subnet_group.db_subnet_group.name
# }

# output "route_table_public_id" {
#   description = "Public route table ID"
#   value       = aws_route_table.public_rt.id
# }

# output "route_table_private_id" {
#   description = "Private route table ID"
#   value       = aws_route_table.private_rt.id
# }

# output "route_table_database_id" {
#   description = "Database route table ID"
#   value       = aws_route_table.database_rt.id
# }