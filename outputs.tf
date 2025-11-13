########## VPC OUTPUT ##########
output "vpc_id" {
  description = "VPC ID"
  value       = module.vpc.vpc_id
}

########## SUBNET OUTPUTS ##########
output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = module.subnets.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Private subnet IDs"
  value       = module.subnets.private_subnet_ids
}

########## LOAD BALANCER OUTPUT ##########
output "alb_dns_name" {
  description = "DNS name of the Application Load Balancer"
  value       = module.lb.alb_dns_name
}

########## RDS OUTPUT ##########
output "rds_endpoint" {
  description = "RDS endpoint address"
  value       = module.rds.db_endpoint
}

########## EC2 OUTPUT ##########
# IMPORTANT:
# This output will only work if modules/ec2/outputs.tf defines "public_ip"
# If the EC2 module does NOT output "public_ip", this will return null (safe).
output "ec2_public_ip" {
  description = "Public IP of the standalone EC2 instance (null if no public IP)"
  value       = try(module.ec2.public_ip, null)
}

########## ASG OUTPUT ##########
output "asg_name" {
  description = "Auto Scaling Group name"
  value       = module.asg.asg_name
}
