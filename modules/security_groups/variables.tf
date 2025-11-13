variable "vpc_id" {
  type        = string
  description = "VPC ID"
}

variable "alb_sg_name" {
  type        = string
  description = "ALB SG name"
}

variable "app_sg_name" {
  type        = string
  description = "APP SG Name"
}

variable "db_sg_name" {
  type        = string
  description = "DB SG name"
}

variable "my_ip_cidr" {
  type        = string
  description = "MY IP CIDR for SSH"
}