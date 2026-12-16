# Step 05 - Inputs for the EC2 instance and separately attached data volume.
variable "name_prefix" {
  description = "Short name used in resource names and tags."
  type        = string
}

variable "vpc_id" {
  description = "VPC in which the instance security group is created."
  type        = string
}

variable "subnet_id" {
  description = "Subnet in which the EC2 instance is launched."
  type        = string
}

variable "availability_zone" {
  description = "Availability Zone shared by the instance and EBS data volume."
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type for the lab."
  type        = string
  default     = "t3.micro"
}

variable "data_volume_size" {
  description = "Size in GiB of the attached data volume. Keep constant during type migration."
  type        = number
  default     = 10

  validation {
    condition     = var.data_volume_size >= 1
    error_message = "data_volume_size must be at least 1 GiB."
  }
}

variable "data_volume_type" {
  description = "EBS data volume type. Start with gp2, then change to gp3."
  type        = string
  default     = "gp2"

  validation {
    condition     = contains(["gp2", "gp3"], var.data_volume_type)
    error_message = "This lab supports gp2 and gp3 for the data volume."
  }
}

variable "data_volume_iops" {
  description = "GP3 IOPS. Ignored while the data volume type is gp2."
  type        = number
  default     = 3000
}

variable "data_volume_throughput" {
  description = "GP3 throughput in MiB/s. Ignored while the data volume type is gp2."
  type        = number
  default     = 125
}

variable "tags" {
  description = "Common tags applied to compute and storage resources."
  type        = map(string)
  default     = {}
}
