# Step 25 - Resource import and drift detection practice

## Import an existing EBS volume

If an EBS volume exists in AWS but is not managed by this Terraform state:

1. Write a matching aws_ebs_volume resource block in the correct environment root/module.
2. Use the actual volume ID from AWS.
3. Preview import with an import block (Terraform 1.5+) or use terraform import.
4. Run terraform plan and reconcile configuration with the imported resource before applying.

Example import block (adapt the resource address and ID):

    import {
      to = module.ec2.aws_ebs_volume.data
      id = "vol-0123456789abcdef0"
    }

CLI alternative:

    terraform import module.ec2.aws_ebs_volume.data vol-0123456789abcdef0

Do not run both approaches for the same resource/state.

## Detect drift

1. Make a controlled, non-production manual change to a safe attribute such as a tag.
2. Run terraform plan.
3. Review the difference between configuration, state, and the live object.
4. Decide whether Terraform configuration should be updated or the live resource reconciled.
5. Apply only after understanding the impact.

Refresh-only review:

    terraform plan -refresh-only

To persist refreshed state without changing remote infrastructure:

    terraform apply -refresh-only

Review the plan first; refresh-only is not a substitute for understanding unexpected drift.
