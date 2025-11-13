output "igw_id" {
  value       = aws_internet_gateway.igw.id
  description = "Internet Gateway ID"
}

output "public_route_table_id" {
  value       = aws_route_table.public_rt.id
  description = "Public Route Table ID"
}
