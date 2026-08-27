# bootstrap

The one stack that runs on local state, because it is the stack that creates
remote state.

Applied once, before anything else in `infra/` existed. Rebuilding it from an
empty AWS account is `cp .env.example .env`, fill in the alert address, then
`make bootstrap-init`, `make bootstrap-plan`, `make bootstrap-apply`.

### Where values come from

`terraform.tfvars` is **committed**. It holds configuration (region, project,
repo slug, budget ceiling), and versioning that is the point.

`.env` at the repo root is **not** committed. It holds the one value that
should not be public, exported as `TF_VAR_budget_notification_email`. The
Makefile sources it before every Terraform command, so nothing needs exporting
by hand. Terraform reads any `TF_VAR_<name>` variable from the environment.

If a tfvars file ever has to carry a secret, name it `*.secret.tfvars`, which
is gitignored.

## What it creates

| Resource                      | Why                                                                                                      |
| ----------------------------- | -------------------------------------------------------------------------------------------------------- |
| S3 bucket                     | Terraform state for every other stack. Versioned, encrypted, TLS-only, 90-day version retention.         |
| GitHub OIDC provider          | Lets Actions exchange a short-lived token for an AWS role, so no access keys exist anywhere.             |
| `shortlink-github-plan` role  | Read-only. Assumed by `terraform plan` on pull requests, including from forks.                           |
| `shortlink-github-apply` role | Assumed by applies, and only from `refs/heads/main`. A pull request cannot reach it.                     |
| Budget alarm                  | Emails at 50% and 90% of actual spend, and at 100% forecast. The safety net for a forgotten `make down`. |

## State

The first apply ran on a local backend, because the bucket did not exist yet.
Its state was then migrated into that bucket with
`terraform init -migrate-state`, and no Terraform state lives outside S3.

## Role ARNs in GitHub

The two role ARNs and the region are published as repository variables, read
by workflows as `${{ vars.AWS_PLAN_ROLE_ARN }}` and so on:

```bash
gh variable set AWS_PLAN_ROLE_ARN  --body "$(terraform output -raw github_plan_role_arn)"
gh variable set AWS_APPLY_ROLE_ARN --body "$(terraform output -raw github_apply_role_arn)"
gh variable set AWS_REGION         --body "$(terraform output -raw aws_region)"
```

Variables rather than secrets. A role ARN is an identifier and is useless
without the OIDC trust, which is scoped to this repository.

## Destroying it

`prevent_destroy` is set on the state bucket, deliberately. Destroying the
bootstrap stack means destroying the state of everything else, so removing
that guard takes a deliberate edit.
