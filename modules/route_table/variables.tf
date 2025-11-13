variable "vpc_id" {
  type        = string
  description = "VPC ID"
}

variable "igw_name" {
  type        = string
  description = "Internet Gateway name"
}

variable "route_table_name" {
  type        = string
  description = "Public Route Table name"
}

variable "public_subnet_a_id" {
  type        = string
  description = "Public Subnet A ID"
}

variable "public_subnet_b_id" {
  type        = string
  description = "Public Subnet B ID"
}
