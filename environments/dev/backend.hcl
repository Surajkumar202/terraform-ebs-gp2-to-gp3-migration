# Step 11 - Replace the bucket placeholder with a pre-created state bucket.
# Use a unique key for Dev. The bucket must have versioning and public access
# blocking enabled. Terraform 1.11+ supports native S3 lock files.
bucket       = "REPLACE_WITH_YOUR_TERRAFORM_STATE_BUCKET"
key          = "ebs-gp2-gp3/dev/terraform.tfstate"
region       = "us-east-1"
encrypt      = true
use_lockfile = true
