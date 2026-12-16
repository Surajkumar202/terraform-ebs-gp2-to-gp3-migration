# Step 19 - Production inputs are deliberately separate from non-production.
variable "aws_region" {
  type        = string
  description = "AWS region for Production."
  default     = "us-east-1"
}

variable "environment" {
  type        = string
  description = "Environment name."
  default     = "prod"
}

variable "vpc_cidr" {
  type        = string
  description = "Production VPC CIDR."
  default     = "10.30.0.0/16"
}

variable "subnet_cidr" {
  type        = string
  description = "Production subnet CIDR."
  default     = "10.30.1.0/24"
}

variable "availability_zone" {
  type        = string
  description = "AZ for Production resources."
  default     = "us-east-1a"
}

variable "instance_type" {
  type        = string
  description = "Production lab EC2 instance type; increase only after capacity and cost review."
  default     = "t3.micro"
}

variable "data_volume_size" {
  type        = number
  description = "Production data volume capacity in GiB."
  default     = 10
}

variable "data_volume_type" {
  type        = string
  description = "Start with GP2 for the migration exercise."
  default     = "gp2"
}

variable "data_volume_iops" {
  type        = number
  description = "GP3 IOPS."
  default     = 3000
}

variable "data_volume_throughput" {
  type        = number
  description = "GP3 throughput in MiB/s."
  default     = 125
}
