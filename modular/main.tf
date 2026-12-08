
module "vpc" {
  source = "./modules/vpc"

  vpc_cidr = var.vpc_cidr
  vpc_name = "${var.project_name}-vpc"

  tags = {
    Architecture = "modular"
  }
}

module "public_subnets" {
  source   = "./modules/subnet"
  for_each = var.public_subnets

  vpc_id                  = module.vpc.vpc_id
  subnet_cidr             = each.value.cidr_block
  availability_zone       = each.value.availability_zone
  map_public_ip_on_launch = false
  subnet_name             = "${var.project_name}-${each.key}"

  tags = {
    Architecture = "modular"
    Environment  = "dev"
    Tier         = "public"
  }
}

module "private_subnets" {
  source   = "./modules/subnet"
  for_each = var.private_subnets

  vpc_id                  = module.vpc.vpc_id
  subnet_cidr             = each.value.cidr_block
  availability_zone       = each.value.availability_zone
  map_public_ip_on_launch = false
  subnet_name             = "${var.project_name}-${each.key}"

  tags = {
    Architecture = "modular"
    Environment  = "dev"
    Tier         = "private"
  }
}

module "networking" {
  source = "./modules/networking"

  vpc_id = module.vpc.vpc_id

  subnet_ids = toset([
    for subnet in module.public_subnets : subnet.subnet_id
  ])

  internet_gateway_name = "${var.project_name}-igw"
  route_table_name      = "${var.project_name}-public-rt"

  tags = {
    Architecture = "modular"
    Environment  = "dev"
  }
}
