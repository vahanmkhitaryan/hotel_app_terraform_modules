### Internet Gateway ###
resource "aws_internet_gateway" "igw" {
  vpc_id = var.vpc_id

  tags = {
    Name = var.igw_name
  }
}

### Public Route Table ###
resource "aws_route_table" "public_rt" {
  vpc_id = var.vpc_id

  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = aws_internet_gateway.igw.id # FIXED
  }

  tags = {
    Name = var.route_table_name
  }
}

### Route Table Associations ###
resource "aws_route_table_association" "public_a" {
  subnet_id      = var.public_subnet_a_id
  route_table_id = aws_route_table.public_rt.id
}

resource "aws_route_table_association" "public_b" {
  subnet_id      = var.public_subnet_b_id
  route_table_id = aws_route_table.public_rt.id
}
