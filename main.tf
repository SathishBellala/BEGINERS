module "vm" {
  count         = length(local.bastion_names)
  source        = "./modules/vm"
  ami_id        = var.ami_id
  instance_type = var.instance_type
  subnet_id     = local.subnet_ids[count.index]
  instance_name = local.bastion_names[count.index]

  tags = {
    environment = var.environment
    project     = var.project
  }
}

module "vpc" {
  source      = "./modules/vpc"
  project     = var.project
  environment = var.environment
  vpc_cidr    = var.vpc_cidr
  region      = var.region
}

module "public_subnet" {
  count             = length(var.public_subnet_cidrs)
  source            = "./modules/subnet"
  vpc_id            = module.vpc.vpc_id
  cidr_block        = var.public_subnet_cidrs[count.index]
  availability_zone = var.availability_zones[count.index]
  subnet_type       = "public"

  tags = {
    environment = var.environment
    project     = var.project
  }
}


# module "public_subnet_1" {
#   source            = "./modules/subnet"
#   vpc_id            = module.vpc.vpc_id
#   cidr_block        = var.public_subnet_cidr_1
#   availability_zone = var.availability_zones[0]
#   subnet_type       = "public"

#   tags = {
#     environment = var.environment
#     project     = var.project
#   }
# }

# module "public_subnet_2" {
#   source            = "./modules/subnet"
#   vpc_id            = module.vpc.vpc_id
#   cidr_block        = var.public_subnet_cidr_2
#   availability_zone = var.availability_zones[1]
#   subnet_type       = "public"

#   tags = {
#     environment = var.environment
#     project     = var.project
#   }
# }

# module "public_subnet_3" {
#   source            = "./modules/subnet"
#   vpc_id            = module.vpc.vpc_id
#   cidr_block        = var.public_subnet_cidr_3
#   availability_zone = var.availability_zones[0] # or [2] if you want 3rd AZ
#   subnet_type       = "public"

#   tags = {
#     environment = var.environment
#     project     = var.project
#   }
# }




# module "private_subnet_1" {
#   source            = "./modules/subnet"
#   vpc_id            = module.vpc.vpc_id
#   subnet_cidr       = var.private_subnet_cidr_1
#   availability_zone = var.availability_zones[0]
#   subnet_type       = "private"
#   tags = {
#     environment = var.environment
#     project     = var.project
#   }

# }

# module "private_subnet_2" {
#   source            = "./modules/subnet"
#   vpc_id            = module.vpc.vpc_id
#   subnet_cidr       = var.private_subnet_cidr_2
#   availability_zone = var.availability_zones[1]
#   subnet_type       = "privtae"
#   tags = {
#     environment = var.environment
#     project     = var.project
#   }

# }

# module "database_subnet_1" {
#   source            = "./modules/subnet"
#   vpc_id            = module.vpc.vpc_id
#   subnet_cidr       = var.database_subnet_cidr_1
#   availability_zone = var.availability_zones[0]
#   subnet_type       = "database"
#   tags = {
#     environment = var.environment
#     project     = var.project
#   }

# }

# module "database_subnet_2" {
#   source            = "./modules/subnet"
#   vpc_id            = module.vpc.vpc_id
#   subnet_cidr       = var.database_subnet_cidr_2
#   availability_zone = var.availability_zones[1]
#   subnet_type       = "database"
#   tags = {
#     environment = var.environment
#     project     = var.project
#   }

# }
