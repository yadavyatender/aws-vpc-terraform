module "vpc" {
  source = "./modules/vpc"

  vpc_name              = var.vpc_name
  vpc_cidr              = var.vpc_cidr
  public_subnet_name    = var.public_subnet_name
  public_subnet_cidr    = var.public_subnet_cidr
  private_subnet_names  = var.private_subnet_names
  private_subnet_cidrs  = var.private_subnet_cidrs
  availability_zones    = var.availability_zones
  environment          = var.environment
  project_name         = var.project_name
}