variable "vpc_id" {
  description = "VPC ID for subnets"
  type        = string
}

# Public Subnet A
variable "public_subnet_a_cidr" { type = string }
variable "public_subnet_a_az" { type = string }
variable "public_subnet_a_name" { type = string }

# Public Subnet B
variable "public_subnet_b_cidr" { type = string }
variable "public_subnet_b_az" { type = string }
variable "public_subnet_b_name" { type = string }

# Private Subnet A
variable "private_subnet_a_cidr" { type = string }
variable "private_subnet_a_az" { type = string }
variable "private_subnet_a_name" { type = string }

# Private Subnet B
variable "private_subnet_b_cidr" { type = string }
variable "private_subnet_b_az" { type = string }
variable "private_subnet_b_name" { type = string }