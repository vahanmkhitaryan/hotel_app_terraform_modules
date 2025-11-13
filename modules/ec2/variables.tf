variable "ami_id" {
  description = "AMI ID for EC2"
  type        = string
}

variable "instance_type" {
  description = "EC2 Instance type"
  type        = string
}

variable "subnet_id" {
  description = "EC2's subnet ID"
  type        = string
}

variable "security_group_id" {
  description = "Security Group ID for EC2"
  type        = string
}

variable "key_name" {
  description = "Key Pair Name"
  type        = string
}

variable "iam_instance_profile" {
  description = "IAM instance Profile for ECR, SSM, etc."
  type        = string
}

variable "instance_name" {
  description = "EC2 instance Name"
  type        = string
}

variable "volume_size" {
  description = "Root disc volume size"
  type        = number
  default     = 8
}

variable "user_data" {
  description = "User data from root's template"
  type        = string
}