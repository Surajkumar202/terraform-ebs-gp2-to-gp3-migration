# Step 07 - Export identifiers used for validation and post-migration checks.
output "instance_id" {
  description = "EC2 instance ID."
  value       = aws_instance.this.id
}

output "data_volume_id" {
  description = "EBS data volume ID; this ID should remain the same during GP2-to-GP3 migration."
  value       = aws_ebs_volume.data.id
}

output "data_volume_type" {
  description = "Configured EBS data volume type."
  value       = aws_ebs_volume.data.type
}

output "availability_zone" {
  description = "Availability Zone hosting the EC2 instance and data volume."
  value       = aws_instance.this.availability_zone
}
