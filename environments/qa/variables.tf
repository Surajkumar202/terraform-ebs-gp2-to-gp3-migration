# Step 14 - QA values are independent from Dev and Production.
variable "aws_region" {
  type        = string
  description = "AWS region for QA."
  default     = "us-east-1"
}

variable "environment" {
  type        = string
  description = "Environment name."
  default     = "qa"
}

variable "vpc_cidr" {
  type        = string
  description = "QA VPC CIDR."
  default     = "10.20.0.0/16"
}

variable "subnet_cidr" {
  type        = string
  description = "QA subnet CIDR."
  default     = "10.20.1.0/24"
}

variable "availability_zone" {
  type        = string
  description = "AZ for QA resources."
  default     = "us-east-1a"
}

variable "instance_type" {
  type        = string
  description = "QA EC2 instance type."
  default     = "t3.micro"
}

variable "data_volume_size" {
  type        = number
  description = "QA data volume size in GiB."
  default     = 10
}

variable "data_volume_type" {
  type        = string
  description = "Start with GP2, then migrate to GP3."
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
