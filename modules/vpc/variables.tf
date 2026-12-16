# Step 02 - Inputs for the reusable VPC and public-subnet module.
variable "name_prefix" {
  description = "Short name used in resource tags."
  type        = string
}

variable "vpc_cidr" {
  description = "IPv4 CIDR for this environment VPC."
  type        = string
}

variable "subnet_cidr" {
  description = "IPv4 CIDR for the public subnet."
  type        = string
}

variable "availability_zone" {
  description = "Availability Zone for the subnet and EC2 instance."
  type        = string
}

variable "tags" {
  description = "Common tags applied to networking resources."
  type        = map(string)
  default     = {}
}
