# Step 16 - QA has an independent state object and lock file.
# Replace the bucket placeholder with the same pre-created backend bucket
# or a dedicated QA state bucket, according to your access-control design.
bucket       = "REPLACE_WITH_YOUR_TERRAFORM_STATE_BUCKET"
key          = "ebs-gp2-gp3/qa/terraform.tfstate"
region       = "us-east-1"
encrypt      = true
use_lockfile = true
