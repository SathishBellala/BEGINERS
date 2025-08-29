terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
  required_version = ">= 1.3.0"
}

provider "aws" {
  region = var.region
}



# Create VPC
resource "aws_vpc" "main" {
  cidr_block           = var.vpc_cidr
  enable_dns_support   = true
  enable_dns_hostnames = true

  tags = {
    Name        = "${var.project}-${var.environment}-vpc"
    Environment = var.environment
    Project     = var.project
  }
}

# Internet Gateway attached to VPC
resource "aws_internet_gateway" "igw" {
  vpc_id = aws_vpc.main.id

  tags = {
    Name        = "${var.project}-${var.environment}-igw"
    Environment = var.environment
    Project     = var.project
  }
}

# PUBLIC SUBNETS
# resource "aws_subnet" "public_1" {
#   vpc_id                  = aws_vpc.main.id
#   cidr_block              = var.public_subnet_cidr_1
#   map_public_ip_on_launch = true
#   availability_zone       = var.availability_zones[0]

#   tags = {
#     Name        = "${var.project}-${var.environment}-public-subnet-1"
#     Environment = var.environment
#     Project     = var.project
#     Tier        = "public"
#   }
# }

# resource "aws_subnet" "public_2" {
#   vpc_id                  = aws_vpc.main.id
#   cidr_block              = var.public_subnet_cidr_2
#   map_public_ip_on_launch = true
#   availability_zone       = var.availability_zones[1]

#   tags = {
#     Name        = "${var.project}-${var.environment}-public-subnet-2"
#     Environment = var.environment
#     Project     = var.project
#     Tier        = "public"
#   }
# }

# # PRIVATE SUBNETS
# resource "aws_subnet" "private_1" {
#   vpc_id                  = aws_vpc.main.id
#   cidr_block              = var.private_subnet_cidr_1
#   map_public_ip_on_launch = false
#   availability_zone       = var.availability_zones[0]

#   tags = {
#     Name        = "${var.project}-${var.environment}-private-subnet-1"
#     Environment = var.environment
#     Project     = var.project
#     Tier        = "private"
#   }
# }

# resource "aws_subnet" "private_2" {
#   vpc_id                  = aws_vpc.main.id
#   cidr_block              = var.private_subnet_cidr_2
#   map_public_ip_on_launch = false
#   availability_zone       = var.availability_zones[1]

#   tags = {
#     Name        = "${var.project}-${var.environment}-private-subnet-2"
#     Environment = var.environment
#     Project     = var.project
#     Tier        = "private"
#   }
# }

# # DATABASE SUBNETS
# resource "aws_subnet" "database_1" {
#   vpc_id                  = aws_vpc.main.id
#   cidr_block              = var.database_subnet_cidr_1
#   map_public_ip_on_launch = false
#   availability_zone       = var.availability_zones[0]

#   tags = {
#     Name        = "${var.project}-${var.environment}-database-subnet-1"
#     Environment = var.environment
#     Project     = var.project
#     Tier        = "database"
#   }
# }

# resource "aws_subnet" "database_2" {
#   vpc_id                  = aws_vpc.main.id
#   cidr_block              = var.database_subnet_cidr_2
 
#   availability_zone       = var.availability_zones[1]

#   tags = {
#     Name        = "${var.project}-${var.environment}-database-subnet-2"
#     Environment = var.environment
#     Project     = var.project
#     Tier        = "database"
#   }
# }
# --- Elastic IP for NAT Gateway ---
# resource "aws_eip" "nat_eip" {
#   domain = "vpc"

#   tags = {
#     Name        = "${var.project}-${var.environment}-nat-eip"
#     Environment = var.environment
#     Project     = var.project
#   }
# }

# --- NAT Gateway in public subnet 1 ---
# resource "aws_nat_gateway" "nat_gw" {
#   allocation_id = aws_eip.nat_eip.id
#   subnet_id     = aws_subnet.public_1.id

#   tags = {
#     Name        = "${var.project}-${var.environment}-nat-gateway"
#     Environment = var.environment
#     Project     = var.project
#   }
# }

# --- Database Subnet Group ---
# resource "aws_db_subnet_group" "db_subnet_group" {
#   name       = "${var.project}-${var.environment}-db-subnet-group"
#   subnet_ids = [
#     aws_subnet.database_1.id,
#     aws_subnet.database_2.id
#   ]

#   tags = {
#     Name        = "${var.project}-${var.environment}-db-subnet-group"
#     Environment = var.environment
#     Project     = var.project
#   }
# }


# Route Table for Public Subnets (Internet Access)
# resource "aws_route_table" "public_rt" {
#   vpc_id = aws_vpc.main.id

#   route {
#     cidr_block = "0.0.0.0/0"
#     gateway_id = aws_internet_gateway.igw.id
#   }

#   tags = {
#     Name        = "${var.project}-${var.environment}-public-rt"
#     Environment = var.environment
#     Project     = var.project
#   }
# }

# Associate Public Route Table to Public Subnets
# resource "aws_route_table_association" "public_1_assoc" {
#   subnet_id      = aws_subnet.public_1.id
#   route_table_id = aws_route_table.public_rt.id
# }

# resource "aws_route_table_association" "public_2_assoc" {
#   subnet_id      = aws_subnet.public_2.id
#   route_table_id = aws_route_table.public_rt.id
# }

# (Optional) You can add NAT gateways and route tables for private & database subnets if needed

# Route Table for Private Subnets (Internet Access)
# resource "aws_route_table" "private_rt" {
#   vpc_id = aws_vpc.main.id

#   route {
#     cidr_block = "0.0.0.0/0"
#     gateway_id = aws_nat_gateway.nat_gw.id
#   }

#   tags = {
#     Name        = "${var.project}-${var.environment}-private-rt"
#     Environment = var.environment
#     Project     = var.project
#   }
# }

# Associate Private Route Table to Private Subnets
# resource "aws_route_table_association" "private_1_assoc" {
#   subnet_id      = aws_subnet.private_1.id
#   route_table_id = aws_route_table.private_rt.id
# }

# resource "aws_route_table_association" "private_2_assoc" {
#   subnet_id      = aws_subnet.private_2.id
#   route_table_id = aws_route_table.private_rt.id
# }


# Route Table for database Subnets (Internet Access)
# resource "aws_route_table" "database_rt" {
#   vpc_id = aws_vpc.main.id

#   route {
#     cidr_block = "0.0.0.0/0"
#     gateway_id = aws_nat_gateway.nat_gw.id
#   }

#   tags = {
#     Name        = "${var.project}-${var.environment}-database-rt"
#     Environment = var.environment
#     Project     = var.project
#   }
# }

# Associate database Route Table to database Subnets
# resource "aws_route_table_association" "database_1_assoc" {
#   subnet_id      = aws_subnet.database_1.id
#   route_table_id = aws_route_table.database_rt.id
# }

# resource "aws_route_table_association" "database_2_assoc" {
#   subnet_id      = aws_subnet.database_2.id
#   route_table_id = aws_route_table.database_rt.id
# }