variable "project" {
  type = string
}
variable "region" {
    type = string
}

variable "environment" {
  type = string
}

variable "vpc_cidr" {
  type = string
}

# variable "public_subnet_cidr_1" {
#   type = string
# }

# variable "public_subnet_cidr_2" {
#   type = string
# }

# variable "private_subnet_cidr_1" {
#   type = string
# }

# variable "private_subnet_cidr_2" {
#   type = string
# }

# variable "database_subnet_cidr_1" {
#   type = string
# }

# variable "database_subnet_cidr_2" {
#   type = string
# }

# variable "availability_zones" {
#   type    = list(string)
# }