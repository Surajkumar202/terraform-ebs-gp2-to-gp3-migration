# Step 26 - Lifecycle, dependencies, count, and for_each

## Dependencies

Prefer implicit dependencies when an argument references another resource output. Use depends_on only when a real dependency exists but Terraform cannot infer it from an expression.

The aws_volume_attachment.data resource references both the volume ID and instance ID, so Terraform infers those dependencies.

## Lifecycle options

- create_before_destroy: create a replacement before destroying the old object where the provider and API allow it.
- prevent_destroy: reject a destroy plan while this rule remains in configuration. Removing the resource block also removes this protection.
- ignore_changes: ignore selected attribute differences; use sparingly because it can hide drift.
- replace_triggered_by: replace a resource when a referenced managed resource or attribute changes.

Do not add lifecycle rules blindly to the GP2-to-GP3 migration. Review the actual plan.

## for_each and count

Use for_each for stable identities such as dev, qa, and prod. Use count for a number of largely interchangeable instances.

Example:

    module "example" {
      source   = "../../modules/example"
      for_each = toset(["dev", "qa", "prod"])
      environment = each.key
    }

Stable addresses look like module.example["dev"].

With count, addresses use indexes such as resource.example[0]. Removing an item from the middle of a list can shift indexes and cause unwanted changes. Always inspect state and plan before changing collection keys.
