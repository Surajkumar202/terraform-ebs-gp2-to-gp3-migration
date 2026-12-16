# Step 20 - Outputs used for Production validation and migration evidence.
output "instance_id" {
  value       = module.ec2.instance_id
  description = "Production EC2 instance ID."
}

output "data_volume_id" {
  value       = module.ec2.data_volume_id
  description = "Production data EBS volume ID."
}

output "data_volume_type" {
  value       = module.ec2.data_volume_type
  description = "Configured Production data volume type."
}

output "availability_zone" {
  value       = module.ec2.availability_zone
  description = "Production Availability Zone."
}
