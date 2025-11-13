terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

############ VPC MODULE ############
module "vpc" {
  source   = "./modules/vpc"
  vpc_cidr = var.vpc_cidr
  vpc_name = var.vpc_name
}

############ SUBNETS MODULE ############
module "subnets" {
  source = "./modules/subnets"

  vpc_id = module.vpc.vpc_id

  public_subnet_a_cidr = var.public_subnet_a_cidr
  public_subnet_a_az   = var.public_subnet_a_az
  public_subnet_a_name = var.public_subnet_a_name

  public_subnet_b_cidr = var.public_subnet_b_cidr
  public_subnet_b_az   = var.public_subnet_b_az
  public_subnet_b_name = var.public_subnet_b_name

  private_subnet_a_cidr = var.private_subnet_a_cidr
  private_subnet_a_az   = var.private_subnet_a_az
  private_subnet_a_name = var.private_subnet_a_name

  private_subnet_b_cidr = var.private_subnet_b_cidr
  private_subnet_b_az   = var.private_subnet_b_az
  private_subnet_b_name = var.private_subnet_b_name
}

############ SECURITY GROUPS MODULE ############
module "security_groups" {
  source = "./modules/security_groups"

  vpc_id      = module.vpc.vpc_id
  alb_sg_name = var.alb_sg_name
  app_sg_name = var.app_sg_name
  db_sg_name  = var.db_sg_name
  my_ip_cidr  = var.my_ip_cidr
}

############ IGW + ROUTE TABLE MODULE ############
module "route_table" {
  source = "./modules/route_table"

  vpc_id             = module.vpc.vpc_id
  igw_name           = var.igw_name
  route_table_name   = var.route_table_name
  public_subnet_a_id = module.subnets.public_subnet_a_id
  public_subnet_b_id = module.subnets.public_subnet_b_id
}

############ RDS MODULE ############
module "rds" {
  source = "./modules/rds"

  db_identifier      = var.db_identifier
  db_name            = var.db_name
  db_username        = var.db_username
  db_password        = var.db_password
  private_subnet_ids = module.subnets.private_subnet_ids
  db_sg_id           = module.security_groups.db_sg_id
}

############ USER DATA ############
locals {
  user_data = templatefile("${path.root}/templates/user_data.sh.tfpl", {
    DB_HOST      = module.rds.db_endpoint
    DB_USER      = var.db_username
    DB_PASS      = var.db_password
    DB_NAME      = var.db_name
    APP_REPO_URL = var.app_repo_url
  })
}


############ LOAD BALANCER MODULE ############
module "lb" {
  source = "./modules/lb"

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.subnets.public_subnet_ids
  alb_sg_id  = module.security_groups.alb_sg_id

  alb_name          = var.alb_name
  target_group_name = var.target_group_name
  listener_port     = 80
  health_check_path = "/"
}

############ EC2 MODULE ############
module "ec2" {
  source = "./modules/ec2"

  ami_id               = var.ami_id
  instance_type        = var.instance_type
  subnet_id            = module.subnets.public_subnet_a_id
  security_group_id    = module.security_groups.app_sg_id
  key_name             = var.key_name
  iam_instance_profile = var.iam_instance_profile
  instance_name        = var.ec2_instance_name
  volume_size          = var.ec2_volume_size

  user_data = local.user_data
}

############ ASG MODULE ############
module "asg" {
  source = "./modules/asg"

  asg_name             = var.asg_name
  ami_id               = var.ami_id
  instance_type        = var.instance_type
  iam_instance_profile = var.iam_instance_profile
  security_group_id    = module.security_groups.app_sg_id
  subnet_ids           = module.subnets.public_subnet_ids
  target_group_arn     = module.lb.target_group_arn
  user_data            = local.user_data
  key_name             = var.key_name

  desired_capacity = var.asg_desired_capacity
  min_size         = var.asg_min_size
  max_size         = var.asg_max_size
}

########## OUTPUTS ##########
# output "vpc_id"               { value = module.vpc.vpc_id }
# output "public_subnet_ids"    { value = module.subnets.public_subnet_ids }
# output "private_subnet_ids"   { value = module.subnets.private_subnet_ids }
# output "alb_dns_name"         { value = module.lb.alb_dns_name }
# output "rds_endpoint"         { value = module.rds.db_endpoint }
# output "ec2_public_ip"        { value = try(module.ec2.public_ip, null) }
# output "asg_name"             { value = module.asg.asg_name }
