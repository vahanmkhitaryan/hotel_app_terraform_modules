variable "vpc_id" {
  type        = string
  description = "VPC ID"
}

variable "subnet_ids" {
  type        = list(string)
  description = "Subnets ALB"
}

variable "alb_sg_id" {
  type        = string
  description = "ALB's SG IDs"
}

variable "target_group_name" {
  type        = string
  description = "Name for target group"
}

variable "listener_port" {
  type    = number
  default = 80
}

variable "health_check_path" {
  type    = string
  default = "/"

}

variable "alb_name" {
  type        = string
  description = "Name of the ALB"
}
