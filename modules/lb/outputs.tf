output "alb_arn" {
  value       = aws_lb.app_lb.arn
  description = "ARN fo ALB"
}

output "alb_dns_name" {
  value       = aws_lb.app_lb.dns_name
  description = "DNS for ALB"
}

output "target_group_arn" {
  value       = aws_lb_target_group.app_lb_tg.arn
  description = "Target group ARN"
}
