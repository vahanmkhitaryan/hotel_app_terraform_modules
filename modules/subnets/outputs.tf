# Public
output "public_subnet_a_id" {
  value       = aws_subnet.public_a.id
  description = "Public Subnet A ID"
}

output "public_subnet_b_id" {
  value       = aws_subnet.public_b.id
  description = "Public Subnet B ID"
}

output "public_subnet_ids" {
  value = [
    aws_subnet.public_a.id,
    aws_subnet.public_b.id,
  ]
}

# Private
output "private_subnet_a_id" {
  value       = aws_subnet.private_a.id
  description = "Private Subnet A ID"
}

output "private_subnet_b_id" {
  value       = aws_subnet.private_b.id
  description = "Private Subnet B ID"
}

output "private_subnet_ids" {
  value = [
    aws_subnet.private_a.id,
    aws_subnet.private_b.id,
  ]
}