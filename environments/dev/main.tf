# Step 08 - Dev is an independent Terraform root module and state boundary.
terraform {
  required_version = ">= 1.11.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  # Backend values are supplied separately from backend.hcl during terraform init.
  backend "s3" {}
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = local.common_tags
  }
}

locals {
  common_tags = {
    Project     = "ebs-gp2-to-gp3-migration"
    Environment = var.environment
    ManagedBy   = "Terraform"
    Owner       = "Cloud-Engineering-Lab"
  }
}

module "vpc" {
  source = "../../modules/vpc"

  name_prefix       = var.environment
  vpc_cidr          = var.vpc_cidr
  subnet_cidr       = var.subnet_cidr
  availability_zone = var.availability_zone
  tags              = local.common_tags
}

module "ec2" {
  source = "../../modules/ec2"

  name_prefix            = var.environment
  vpc_id                 = module.vpc.vpc_id
  subnet_id              = module.vpc.subnet_id
  availability_zone      = var.availability_zone
  instance_type          = var.instance_type
  data_volume_size       = var.data_volume_size
  data_volume_type       = var.data_volume_type
  data_volume_iops       = var.data_volume_iops
  data_volume_throughput = var.data_volume_throughput
  tags                   = local.common_tags
}
