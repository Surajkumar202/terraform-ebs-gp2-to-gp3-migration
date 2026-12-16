# Step 24 - Terraform state, locking, and recovery

## Per-environment state

Each environment is a separate root module and uses a separate S3 key:

- ebs-gp2-gp3/dev/terraform.tfstate
- ebs-gp2-gp3/qa/terraform.tfstate
- ebs-gp2-gp3/prod/terraform.tfstate

Each key has its own native lock object when Terraform acquires a lock. State can contain sensitive values; restrict access.

## Backend prerequisites

Create the S3 bucket outside these environment states. Enable versioning, server-side encryption, and all four S3 Block Public Access settings. Terraform 1.11+ supports use_lockfile = true.

Initialize from each environment directory:

    terraform init -backend-config=backend.hcl

The S3 backend authenticates independently of the AWS provider. Ensure the execution identity can access the state bucket and lock objects.

## State inspection

    terraform state list
    terraform state show module.ec2.aws_ebs_volume.data
    terraform state pull > state-backup.tfstate

Never commit state backups to Git.

## Safe recovery principles

1. Stop all Terraform pipelines and human operators for the affected state.
2. Confirm no active operation holds the lock. Do not delete an active lock object.
3. Preserve the current state before recovery.
4. Identify the correct historical S3 object version and verify it matches the intended infrastructure point in time.
5. Restore carefully using S3 object-version recovery or a reviewed state push. A direct S3 copy bypasses Terraform locking, so keep all writers paused.
6. Validate lineage/serial and inspect the recovered state.
7. Run a plan and reconcile against real AWS resources before resuming deployment.

Avoid terraform state push -force in production. It bypasses lineage and serial safeguards. Use it only in a disposable, isolated exercise when the implications are understood.
