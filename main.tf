module "vpc" {
  source = "./modules/vpc"

  project_name    = var.project_name
  vpc_cidr        = var.vpc_cidr
  public_subnets  = var.public_subnets
  private_subnets = var.private_subnets
  db_subnets      = var.db_subnets
}

module "security_groups" {
  source = "./modules/security-groups"

  project_name = var.project_name
  vpc_id       = module.vpc.vpc_id
}

module "frontend" {
  source = "./modules/ec2"

  project_name        = var.project_name
  name                = "frontend"
  ami_id              = var.ami_id
  instance_type       = var.instance_type
  subnet_ids          = module.vpc.public_subnet_ids
  security_group_ids  = [module.security_groups.frontend_sg]
  key_name            = var.key_name
  user_data           = file("userdata/frontend.sh")
  associate_public_ip = true
}

module "backend" {
  source = "./modules/ec2"

  project_name        = var.project_name
  name                = "backend"
  ami_id              = var.ami_id
  instance_type       = var.instance_type
  subnet_ids          = module.vpc.private_subnet_ids
  security_group_ids  = [module.security_groups.backend_sg]
  key_name            = var.key_name
  user_data           = file("userdata/backend.sh")
  associate_public_ip = false
}

module "database" {
  source = "./modules/database"

  project_name       = var.project_name
  name               = "postgres"
  ami_id             = var.ami_id
  instance_type      = var.instance_type
  subnet_ids         = module.vpc.db_subnet_ids
  security_group_ids = [module.security_groups.database_sg]
  key_name           = var.key_name
  user_data          = file("userdata/postgres.sh")
}
