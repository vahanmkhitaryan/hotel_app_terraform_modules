variable "ami_id" {
  type        = string
  description = "AMI for ASG instances"
}

variable "instance_type" {
  type        = string
  description = "Instance type"
}

variable "asg_name" {
  type        = string
  description = "Name of Auto Scaling Group"
}

variable "security_group_id" {
  type        = string
  description = "SG for ASG instances"
}

variable "subnet_ids" {
  type        = list(string)
  description = "Subnets for ASG"
}

variable "target_group_arn" {
  type        = string
  description = "Target group ARN for ALB"
}

variable "user_data" {
  type        = string
  description = "Rendered user data from root"
}

variable "key_name" {
  type        = string
  description = "EC2 Key Pair name"
}

variable "iam_instance_profile" {
  type        = string
  description = "IAM instance profile for ASG instances"
}

variable "desired_capacity" {
  type    = number
  default = 1
}

variable "min_size" {
  type    = number
  default = 1
}

variable "max_size" {
  type    = number
  default = 2
}
