# Terraform EBS GP2 to GP3 Migration Lab

A small, interview-oriented Infrastructure as Code project that provisions an isolated AWS network, one EC2 instance, and one attached GP2 data volume in each of three environments (dev, qa, prod). The follow-up change migrates the attached data volume from GP2 to GP3 using Terraform.

## Learning goals

- Reusable Terraform modules for VPC and EC2/EBS.
- Separate root modules and state files for dev, qa, and prod (same AWS account in this lab).
- S3 remote state, bucket versioning, encryption, and native S3 lock files.
- Terraform variables, locals, outputs, data sources, for_each, lifecycle, dependencies, import, and drift exercises.
- Git feature branches, pull requests, and a Jenkins pipeline skeleton for plan/approval/apply.
- A controlled GP2-to-GP3 migration with plan review and post-change verification.

## Architecture

terraform-ebs-gp2-to-gp3-migration/
  modules/
    vpc/
    ec2/
  environments/
    dev/
    qa/
    prod/
  scripts/
  docs/
  Jenkinsfile.example
  README.md

Each environment directory is an independent Terraform root module. All three call the same child modules. In this lab, the environments use one AWS account but separate VPC CIDRs and separate Terraform state keys. This is environment separation, not AWS account isolation.

## Important safety notes

- This project creates billable AWS resources (EC2, EBS, and networking). Use a disposable lab account, review every plan, and destroy resources when finished.
- The EC2 instance has no inbound security-group rules. It receives a public IPv4 address only so its SSM agent can reach AWS Systems Manager through the internet gateway. The instance role includes AmazonSSMManagedInstanceCore; connect using Session Manager, not SSH.
- The attached data volume starts as GP2. The root volume is GP3 and is not part of the migration exercise.
- The GP2-to-GP3 change keeps the same data-volume size and ID. Review the plan and confirm an in-place update before applying.
- GP3 IOPS/throughput in this lab are example baseline values; validate real workload requirements before using them in production.
- Snapshots and a tested recovery plan are recommended before production volume modifications.
- Do not commit AWS credentials, Terraform state, plan files, or real tfvars files.
- The S3 backend bucket must be created separately before terraform init. Do not try to create a backend bucket using the same state that depends on it.

## Prerequisites

- Terraform 1.11 or later (native S3 locking with use_lockfile = true).
- AWS CLI and credentials for a lab AWS account.
- An AWS region that supports the selected EC2 instance type and EBS features.
- IAM permissions for VPC, EC2, EBS, IAM instance profile, SSM, and the selected S3 backend.
- A pre-created S3 bucket with versioning, encryption, and all public-access-block settings enabled.

## First deployment

From the repository root:

1. Create the S3 backend bucket separately and note its name.
2. Edit environments/dev/backend.hcl and replace the bucket placeholder.
3. Review environments/dev/terraform.tfvars.example; copy it to terraform.tfvars and adjust values.
4. Deploy Dev:

    cd environments/dev
    cp terraform.tfvars.example terraform.tfvars
    terraform init -backend-config=backend.hcl
    terraform fmt -recursive
    terraform validate
    terraform plan
    terraform apply

Repeat for QA and Production from their respective directories, after reviewing their CIDRs and backend keys. Each root has an independent state.

## GP2-to-GP3 migration workflow

1. Create a feature branch, for example feature/dev-gp2-to-gp3.
2. In the selected environment variables, set data_volume_type = "gp3".
3. Run terraform fmt, validate, and plan.
4. Confirm the plan modifies the existing EBS volume in place; do not apply if it proposes replacement or unexpected changes.
5. Open a pull request and obtain review.
6. Merge only after approval; run the Jenkins pipeline with the intended environment and an explicit apply approval.
7. Verify the volume type, modification state, EC2/SSM connectivity, and application/storage metrics.
8. Promote the same reviewed change to QA and then Production with environment-specific approvals.

For GP2-to-GP3, changing the volume type without changing capacity does not require filesystem expansion. Always validate application compatibility, EBS modification status, and workload performance.

## Jenkins

Jenkinsfile.example is a starter pipeline. The Jenkins agent must already have Terraform and an AWS identity (prefer an instance role or a short-lived assumed role). Configure Jenkins to use the correct environment backend file and credentials. The pipeline defaults to plan-only; set its apply parameter deliberately and retain the approval gate.

## Guided exercises

See docs/ for state recovery, import/drift, lifecycle, and multi-account notes. Each Terraform file includes comments describing its responsibility. Git commits are organized by implementation step so the history can be reviewed as a learning guide.
