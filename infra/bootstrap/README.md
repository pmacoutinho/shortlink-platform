# bootstrap

The one stack that runs on local state, because it is the stack that creates
remote state.

Run once, before anything else in `infra/` exists.

```bash
cp .env.example .env    # at the repo root
$EDITOR .env            # set TF_VAR_budget_notification_email

make bootstrap-init
make bootstrap-plan     # read this properly the first time
make bootstrap-apply
```

### Where values come from

`terraform.tfvars` is **committed** — it holds configuration (region, project,
repo slug, budget ceiling), and versioning that is the point.

`.env` at the repo root is **not** committed. It holds the one value that
should not be public, exported as `TF_VAR_budget_notification_email`. The
Makefile sources it before every Terraform command, so nothing needs exporting
by hand. Terraform reads any `TF_VAR_<name>` variable from the environment.

If a tfvars file ever has to carry a secret, name it `*.secret.tfvars` — that
pattern is gitignored.

## What it creates

| Resource                      | Why                                                                                                      |
| ----------------------------- | -------------------------------------------------------------------------------------------------------- |
| S3 bucket                     | Terraform state for every other stack. Versioned, encrypted, TLS-only, 90-day version retention.         |
| GitHub OIDC provider          | Lets Actions exchange a short-lived token for an AWS role, so no access keys exist anywhere.             |
| `shortlink-github-plan` role  | Read-only. Assumed by `terraform plan` on pull requests, including from forks.                           |
| `shortlink-github-apply` role | Assumed by applies, and only from `refs/heads/main`. A pull request cannot reach it.                     |
| Budget alarm                  | Emails at 50% and 90% of actual spend, and at 100% forecast. The safety net for a forgotten `make down`. |

## After the first apply

Two follow-ups:

1. **Migrate this stack into its own bucket.** Uncomment the `backend "s3"`
   block in `versions.tf`, fill in the bucket name from the output, then
   `terraform init -migrate-state`. After that no Terraform state lives on
   your laptop.

2. **Publish the role ARNs to GitHub** so CI can assume them:

   ```bash
   gh variable set AWS_PLAN_ROLE_ARN  --body "$(terraform output -raw github_plan_role_arn)"
   gh variable set AWS_APPLY_ROLE_ARN --body "$(terraform output -raw github_apply_role_arn)"
   gh variable set AWS_REGION         --body "$(terraform output -raw aws_region)"
   ```

   These are variables, not secrets. A role ARN is not sensitive — it is
   useless without the OIDC trust, which is scoped to this repository.

## Destroying it

`prevent_destroy` is set on the state bucket, deliberately. Destroying the
bootstrap stack means destroying the state of everything else, so it takes a
manual edit to do by accident.
