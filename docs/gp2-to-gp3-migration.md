# Step 23 - GP2 to GP3 migration runbook

## Scope

This project creates one separately managed 10-GiB GP2 data volume and attaches it to an EC2 instance. The EC2 root volume is GP3 and is not changed by this exercise.

## Before the change

1. Start with Dev. Record the EC2 instance ID and EBS data volume ID using terraform output.
2. Confirm the data volume is attached and review its size, type, IOPS, throughput, encryption, and AZ.
3. Review application/storage metrics and confirm GP3 settings fit the workload.
4. Take an EBS snapshot if required by the recovery policy. Record the snapshot ID.
5. Create a Git feature branch and change only data_volume_type from gp2 to gp3.
6. Keep data_volume_size unchanged for a type-only change.

## Plan review

Run from the environment root:

    terraform fmt -recursive
    terraform validate
    terraform plan -out=gp2-to-gp3.tfplan

Review the saved plan. It must show an in-place update to aws_ebs_volume.data. Stop if it proposes replacement, size changes, attachment replacement, instance replacement, or unrelated networking changes.

## Apply and verify

After review and approval:

    terraform apply gp2-to-gp3.tfplan

Then verify:

    aws ec2 describe-volumes --volume-ids VOL_ID
    aws ec2 describe-volumes-modifications --volume-ids VOL_ID

Expected type: gp3. Monitor modification state and validate EC2/SSM access plus application/storage metrics.

## Promotion

Promote the same reviewed code change through Dev, QA, and Production using each environment's own backend state, credentials, and approval controls. Do not copy one environment's state file into another.

## Filesystem note

A type-only GP2-to-GP3 modification with unchanged volume capacity does not require filesystem expansion. Filesystem growth is separate and is needed when capacity is increased and the OS/filesystem must use the additional space.

## Recovery note

A snapshot is a recovery point, not an automatic rollback switch. EBS volume modification requests cannot simply be cancelled after submission. Evaluate the actual volume state and workload before choosing recovery.
