##### Public Subnet A ######
resource "aws_subnet" "public_a" {
  vpc_id            = var.vpc_id
  cidr_block        = var.public_subnet_a_cidr
  availability_zone = var.public_subnet_a_az

  tags = {
    Name = var.public_subnet_a_name
  }
}

#### Public Subnet B ####
resource "aws_subnet" "public_b" {
  vpc_id            = var.vpc_id
  cidr_block        = var.public_subnet_b_cidr
  availability_zone = var.public_subnet_b_az

  tags = {
    Name = var.public_subnet_b_name
  }
}

##### Private Subnet A ####
resource "aws_subnet" "private_a" {
  vpc_id                  = var.vpc_id
  cidr_block              = var.private_subnet_a_cidr
  availability_zone       = var.private_subnet_a_az
  map_public_ip_on_launch = false
  tags = {
    Name = var.private_subnet_a_name
  }
}

##### Private Subnet B ###
resource "aws_subnet" "private_b" {
  vpc_id                  = var.vpc_id
  cidr_block              = var.private_subnet_b_cidr
  availability_zone       = var.private_subnet_b_az
  map_public_ip_on_launch = false
  tags = {
    Name = var.private_subnet_b_name
  }
}