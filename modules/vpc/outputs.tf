output "vpc_id" {
  value       = aws_vpc.this.id
  description = "ID of the VPC."
}

output "public_subnet_ids" {
  value       = aws_subnet.public[*].id
  description = "List of public subnet IDs."
}

output "private_subnet_ids" {
  value       = aws_subnet.private[*].id
  description = "List of private subnet IDs."
}

output "internet_gateway_id" {
  value       = var.create_igw ? aws_internet_gateway.this[0].id : null
  description = "ID of the Internet Gateway."
}

output "nat_gateway_ids" {
  value       = aws_nat_gateway.this[*].id
  description = "List of NAT Gateway IDs."
}
