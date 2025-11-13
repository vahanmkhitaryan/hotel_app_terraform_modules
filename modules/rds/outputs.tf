output "db_endpoint" {
  value       = aws_db_instance.mysql.address
  description = "RDS endpoint address"
}

output "db_name" {
  value       = var.db_name
  description = "Database name"
}

output "db_username" {
  value       = var.db_username
  description = "Master username"
}
