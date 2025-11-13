##### DB SUBNET GROUP #####
resource "aws_db_subnet_group" "db_subnets" {
  name       = "${var.db_identifier}-subnet-group"
  subnet_ids = var.private_subnet_ids

  tags = {
    Name = "${var.db_identifier}-subnet-group"
  }
}

###### RDS INSTANCE #####
resource "aws_db_instance" "mysql" {
  identifier        = var.db_identifier
  engine            = "mysql"
  engine_version    = var.engine_version
  instance_class    = var.instance_class
  allocated_storage = var.allocated_storage
  storage_type      = "gp3"

  db_subnet_group_name = aws_db_subnet_group.db_subnets.id
  vpc_security_group_ids = [var.db_sg_id]

  username = var.db_username
  password = var.db_password
  db_name  = var.db_name

  publicly_accessible = false
  skip_final_snapshot = true
  deletion_protection = false

  lifecycle {
    create_before_destroy = true
  }

  tags = {
    Name = var.db_identifier
  }
}
