# Step 04 - Expose networking identifiers to the EC2 child module.
output "vpc_id" {
  description = "ID of the environment VPC."
  value       = aws_vpc.this.id
}

output "subnet_id" {
  description = "ID of the public subnet."
  value       = aws_subnet.public.id
}
