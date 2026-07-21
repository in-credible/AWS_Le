output "vpc_id" {
  description = "ID of the created VPC."
  value       = aws_vpc.main.id
}

output "public_subnet_ids" {
  description = "IDs of the public subnets."
  value       = { for name, subnet in aws_subnet.public : name => subnet.id }
}

output "private_subnet_ids" {
  description = "IDs of the private subnets."
  value       = { for name, subnet in aws_subnet.private : name => subnet.id }
}

output "baseline_security_group_id" {
  description = "ID of the baseline security group."
  value       = aws_security_group.baseline.id
}
