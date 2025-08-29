module "vm" {
  source        = "./modules/vm"
  subnet_id     = module.public_subnet_1.subnet_id      # Assuming public_subnet_1 is your public subnet module
  instance_name = var.instance_name
  instance_type = var.instance_type
  ami_id        = var.ami_id               # Example: Amazon Linux 2 AMI in us-east-1
  tags = {
    Environment = var.environment
    Project     = var.project
  }
}



module "vpc" {
  source      = "./modules/vpc"
  project     = var.project
  environment = var.environment
  vpc_cidr    = var.vpc_cidr
  region      = var.region
}


module "public_subnet_1" {
  source            = "./modules/subnet"
  vpc_id            = module.vpc.vpc_id
  subnet_cidr       = var.public_subnet_cidr_1
  availability_zone = var.availability_zones[0]
  subnet_type       = "public"
  tags = {
    environment = var.environment
    project     = var.project
  }

}

module "public_subnet_2" {
  source            = "./modules/subnet"
  vpc_id            = module.vpc.vpc_id
  subnet_cidr       = var.public_subnet_cidr_2
  availability_zone = var.availability_zones[1]
  subnet_type       = "public"
  tags = {
    environment = var.environment
    project     = var.project
  }

}

module "private_subnet_1" {
  source            = "./modules/subnet"
  vpc_id            = module.vpc.vpc_id
  subnet_cidr       = var.private_subnet_cidr_1
  availability_zone = var.availability_zones[0]
  subnet_type       = "private"
  tags = {
    environment = var.environment
    project     = var.project
  }

}

module "private_subnet_2" {
  source            = "./modules/subnet"
  vpc_id            = module.vpc.vpc_id
  subnet_cidr       = var.private_subnet_cidr_2
  availability_zone = var.availability_zones[1]
  subnet_type       = "privtae"
  tags = {
    environment = var.environment
    project     = var.project
  }

}

module "database_subnet_1" {
  source            = "./modules/subnet"
  vpc_id            = module.vpc.vpc_id
  subnet_cidr       = var.database_subnet_cidr_1
  availability_zone = var.availability_zones[0]
  subnet_type       = "database"
  tags = {
    environment = var.environment
    project     = var.project
  }

}

module "database_subnet_2" {
  source            = "./modules/subnet"
  vpc_id            = module.vpc.vpc_id
  subnet_cidr       = var.database_subnet_cidr_2
  availability_zone = var.availability_zones[1]
  subnet_type       = "database"
  tags = {
    environment = var.environment
    project     = var.project
  }

}
