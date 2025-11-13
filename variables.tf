########## Provider ##########
variable "aws_region" {
  description = "AWS region to deploy resources"
  type        = string
}

########## VPC ##########
variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}

variable "vpc_name" {
  description = "Name of the VPC"
  type        = string
}

########## PUBLIC SUBNETS ##########
variable "public_subnet_a_cidr" {
  type        = string
  description = "CIDR block for public subnet A"
}

variable "public_subnet_a_az" {
  type        = string
  description = "Availability Zone for public subnet A"
}

variable "public_subnet_a_name" {
  type        = string
  description = "Name of public subnet A"
}

variable "public_subnet_b_cidr" {
  type        = string
  description = "CIDR block for public subnet B"
}

variable "public_subnet_b_az" {
  type        = string
  description = "Availability Zone for public subnet B"
}

variable "public_subnet_b_name" {
  type        = string
  description = "Name of public subnet B"
}

########## PRIVATE SUBNETS ##########
variable "private_subnet_a_cidr" {
  type        = string
  description = "CIDR block for private subnet A"
}

variable "private_subnet_a_az" {
  type        = string
  description = "Availability Zone for private subnet A"
}

variable "private_subnet_a_name" {
  type        = string
  description = "Name of private subnet A"
}

variable "private_subnet_b_cidr" {
  type        = string
  description = "CIDR block for private subnet B"
}

variable "private_subnet_b_az" {
  type        = string
  description = "Availability Zone for private subnet B"
}

variable "private_subnet_b_name" {
  type        = string
  description = "Name of private subnet B"
}

########## SECURITY GROUPS ##########
variable "alb_sg_name" {
  type        = string
  description = "ALB security group name"
}

variable "app_sg_name" {
  type        = string
  description = "Application instance security group name"
}

variable "db_sg_name" {
  type        = string
  description = "RDS security group name"
}

variable "my_ip_cidr" {
  type        = string
  description = "Your public IP in CIDR format for SSH"
}

########## IGW + ROUTE TABLE ##########
variable "igw_name" {
  type        = string
  description = "Internet Gateway name"
}

variable "route_table_name" {
  type        = string
  description = "Route table name"
}

########## RDS ##########
variable "db_identifier" {
  type        = string
  description = "RDS DB identifier"
}

variable "db_name" {
  type        = string
  description = "Database name"
}

variable "db_username" {
  type        = string
  description = "Database master username"
}

variable "db_password" {
  type        = string
  sensitive   = true
  description = "Database master password"
}

########## USER DATA / APP ##########
variable "app_repo_url" {
  type        = string
  description = "Git repo URL for application"
}

########## LOAD BALANCER ##########
variable "alb_name" {
  type        = string
  description = "ALB name"
}

variable "target_group_name" {
  type        = string
  description = "Target group name"
}

########## EC2 INSTANCE ##########
variable "ami_id" {
  type        = string
  description = "AMI ID"
}

variable "instance_type" {
  type        = string
  description = "EC2 instance type"
}

variable "key_name" {
  type        = string
  description = "EC2 key pair name"
}

variable "iam_instance_profile" {
  type        = string
  description = "IAM instance profile for EC2/ASG"
}

variable "ec2_instance_name" {
  type        = string
  description = "Standalone EC2 instance name"
}

variable "ec2_volume_size" {
  type        = number
  description = "Root volume size (GB)"
}

########## ASG ##########
variable "asg_name" {
  type        = string
  description = "Auto Scaling Group name"
}

variable "asg_desired_capacity" {
  type        = number
  description = "Desired ASG capacity"
}

variable "asg_min_size" {
  type        = number
  description = "Minimum ASG size"
}

variable "asg_max_size" {
  type        = number
  description = "Maximum ASG size"
}
