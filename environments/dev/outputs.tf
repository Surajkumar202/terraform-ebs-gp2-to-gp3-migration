# Step 10 - Outputs support deployment verification and migration checks.
output "instance_id" {
  value       = module.ec2.instance_id
  description = "Dev EC2 instance ID."
}

output "data_volume_id" {
  value       = module.ec2.data_volume_id
  description = "Dev data EBS volume ID; capture before and after migration."
}

output "data_volume_type" {
  value       = module.ec2.data_volume_type
  description = "Configured Dev data volume type."
}

output "availability_zone" {
  value       = module.ec2.availability_zone
  description = "Dev Availability Zone."
}
