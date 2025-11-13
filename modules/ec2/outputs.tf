output "instance_id" {
  value       = aws_instance.main_ec2.id
  description = "EC2 instance ID"
}

output "public_ip" {
  value       = aws_instance.main_ec2.public_ip
  description = "Public IP of EC2"
}

output "private_ip" {
  value       = aws_instance.main_ec2.private_ip
  description = "Private Ip of EC2"
}