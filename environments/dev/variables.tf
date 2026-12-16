# Step 09 - Dev-specific inputs; the data volume intentionally starts as GP2.
variable "aws_region" {
  description = "AWS region for the Dev environment."
  type        = string
  default     = "us-east-1"
}

variable "environment" {
  description = "Environment name used in resource tags."
  type        = string
  default     = "dev"
}

variable "vpc_cidr" {
  description = "Dev VPC CIDR."
  type        = string
  default     = "10.10.0.0/16"
}

variable "subnet_cidr" {
  description = "Dev public subnet CIDR."
  type        = string
  default     = "10.10.1.0/24"
}

variable "availability_zone" {
  description = "AZ for Dev subnet, instance, and EBS volume."
  type        = string
  default     = "us-east-1a"
}

variable "instance_type" {
  description = "Dev EC2 instance type."
  type        = string
  default     = "t3.micro"
}

variable "data_volume_size" {
  description = "Data volume capacity in GiB; do not change during type-only migration."
  type        = number
  default     = 10
}

variable "data_volume_type" {
  description = "Start with gp2, then switch to gp3 in a feature branch."
  type        = string
  default     = "gp2"
}

variable "data_volume_iops" {
  description = "GP3 baseline IOPS."
  type        = number
  default     = 3000
}

variable "data_volume_throughput" {
  description = "GP3 baseline throughput in MiB/s."
  type        = number
  default     = 125
}
