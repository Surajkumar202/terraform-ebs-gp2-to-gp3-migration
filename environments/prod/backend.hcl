# Step 21 - Production uses a unique state key and independent lock object.
# Replace the bucket placeholder with a pre-created, access-controlled S3 bucket.
bucket       = "REPLACE_WITH_YOUR_TERRAFORM_STATE_BUCKET"
key          = "ebs-gp2-gp3/prod/terraform.tfstate"
region       = "us-east-1"
encrypt      = true
use_lockfile = true
