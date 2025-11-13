output "alb_sg_id" {
  value       = aws_security_group.alb_sg.id
  description = "ALB SG ID"
}

output "app_sg_id" {
  value       = aws_security_group.app_sg.id
  description = "App SG ID"
}

output "db_sg_id" {
  value       = aws_security_group.db_sg.id
  description = "DB SG ID"
}