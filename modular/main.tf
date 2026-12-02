
module "vpc" {
  source = "./modules/vpc"

  vpc_cidr = var.vpc_cidr
  vpc_name = "${var.project_name}-vpc"

  tags = {
    Architecture = "modular"
  }
}

module "public_subnet" {
  source = "./modules/subnet"

  vpc_id                  = module.vpc.vpc_id
  subnet_cidr             = var.public_subnet_cidr
  availability_zone       = var.availability_zone
  map_public_ip_on_launch = true
  subnet_name             = "${var.project_name}-public-subnet"

  tags = {
    Architecture = "modular"
    Tier         = "public"
  }
}

module "networking" {
  source = "./modules/networking"

  vpc_id                = module.vpc.vpc_id
  subnet_id             = module.public_subnet.subnet_id
  internet_gateway_name = "${var.project_name}-igw"
  route_table_name      = "${var.project_name}-public-rt"

  tags = {
    Architecture = "modular"
  }
}
