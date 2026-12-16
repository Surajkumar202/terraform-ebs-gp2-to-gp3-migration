# Step 15 - Outputs used by QA validation and migration checks.
output "instance_id" {
  value       = module.ec2.instance_id
  description = "QA EC2 instance ID."
}

output "data_volume_id" {
  value       = module.ec2.data_volume_id
  description = "QA data EBS volume ID."
}

output "data_volume_type" {
  value       = module.ec2.data_volume_type
  description = "Configured QA data volume type."
}

output "availability_zone" {
  value       = module.ec2.availability_zone
  description = "QA Availability Zone."
}
