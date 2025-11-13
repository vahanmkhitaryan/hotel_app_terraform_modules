output "asg_name" {
  value       = aws_autoscaling_group.app_asg.name
  description = "ASG Name"
}

output "launch_template_id" {
  value       = aws_launch_template.app_lt.id
  description = "Launch Template ID"
}