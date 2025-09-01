# Project name variable
variable "project" {
  description = "Name of the project"
  type        = string
  default     = "edzy"
}

variable "availability_zones" {
  type    = list(string)
  default = ["us-east-1a", "us-east-1b", "us-east-1c"] # Replace with your own AZs based on the region
}


# Environment variable
variable "environment" {
  description = "Deployment environment (e.g., dev, prod)"
  type        = string
  default     = "dev"
}

# AWS Region
variable "region" {
  description = "AWS region to deploy resources"
  type        = string
  default     = "us-east-1"
}

# VPC CIDR block
variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t3.micro"
}

variable "ami_id" {
  description = "AMI ID for the EC2 instance"
  type        = string
  default     = "ami-0c94855ba95c71c99"
}

variable "public_subnet_cidrs" {
  description = "List of CIDR blocks for public subnets"
  type        = list(string)
}

# Public subnet CIDRs
# variable "public_subnet_cidr_1" {
#   type        = string
#   description = "CIDR block for public subnet 1"
# }

# variable "public_subnet_cidr_2" {
#   type        = string
#   description = "CIDR block for public subnet 2"
# }

# variable "public_subnet_cidr_3" {
#   type        = string
#   description = "CIDR block for public subnet 3"
# }




# # Private subnet CIDRs
# variable "private_subnet_cidr_1" {
#   description = "CIDR block for private subnet 1"
#   type        = string
#   default     = "10.0.61.0/24"
# }

# variable "private_subnet_cidr_2" {
#   description = "CIDR block for private subnet 2"
#   type        = string
#   default     = "10.0.62.0/24"
# }

# # Database subnet CIDRs
# variable "database_subnet_cidr_1" {
#   description = "CIDR block for database subnet 1"
#   type        = string
#   default     = "10.0.51.0/24"
# }

# variable "database_subnet_cidr_2" {
#   description = "CIDR block for database subnet 2"
#   type        = string
#   default     = "10.0.52.0/24"
# }



