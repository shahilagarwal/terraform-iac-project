module "network" {
  source = "../../modules/network"

  environment = var.environment
}
module "security" {
  source = "../../modules/security"

  environment = var.environment
  vpc_id      = module.network.vpc_id
  my_ip       = var.my_ip
}
module "iam" {
  source = "../../modules/iam"

  environment = var.environment
}
module "compute" {
  source = "../../modules/compute"

  environment = var.environment

  public_subnet_id = module.network.public_subnet_1

  ec2_security_group_id = module.security.ec2_security_group_id

  key_name = var.key_name

  instance_profile_name = module.iam.instance_profile_name
}
module "loadbalancer" {
  source = "../../modules/loadbalancer"

  environment = var.environment

  vpc_id = module.network.vpc_id

  public_subnet_1 = module.network.public_subnet_1
  public_subnet_2 = module.network.public_subnet_2

  alb_security_group = module.security.alb_security_group_id

  instance_id = module.compute.instance_id
}
module "database" {
  source = "../../modules/database"

  environment = var.environment

  private_subnet_1 = module.network.private_subnet_1
  private_subnet_2 = module.network.private_subnet_2

  rds_security_group_id = module.security.rds_security_group_id

  db_password = var.db_password
}
module "storage" {
  source = "../../modules/storage"

  environment = var.environment
}
module "monitoring" {
  source = "../../modules/monitoring"

  environment = var.environment

  instance_id = module.compute.instance_id
}