# Step 27 - Multi-account design

This runnable lab uses one AWS account with three environment roots and separate S3 state keys. It does not create three actual AWS accounts.

For a real Dev/QA/Production multi-account organization:

- Keep reusable child modules in the shared modules directory.
- Use one environment root per account, as this repository already does.
- Use an environment-specific deployment role in each target account.
- Have Jenkins assume the appropriate target role before running the matching root, OR configure the AWS provider to assume the target role. Avoid assuming the same target role twice.
- Ensure the CI identity can call sts:AssumeRole and the target role trust policy trusts that identity.
- Give each deployment role least-privilege infrastructure permissions.
- Keep S3 backend identity and AWS provider identity conceptually separate. The backend is initialized before provider operations and needs its own S3 permissions.
- Keep state access restricted. Separate buckets or keys with IAM controls can prevent non-production identities from accessing Production state.
- Require stronger approvals and restricted deployment permissions for Production.

Recommended pipeline:

1. Pull request: fmt, validate, security checks, and plan.
2. Merge to protected Dev branch: assume Dev role, plan, approve as configured, apply.
3. Promote the same reviewed commit to QA using QA credentials and approval.
4. Promote to Production only after QA validation and Production approval.

A single root with provider aliases is possible, but provider configurations cannot be selected dynamically through each.key inside a for_each module call. Separate roots are usually easier to reason about and isolate.
