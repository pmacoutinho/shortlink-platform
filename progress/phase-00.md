# Phase 00: Ground rules

**Status: complete.** Started and finished 26 August 2026.

| Item        | Value                                                                               |
| ----------- | ----------------------------------------------------------------------------------- |
| Repository  | [pmacoutinho/shortlink-platform](https://github.com/pmacoutinho/shortlink-platform) |
| AWS account | `727728513373`, `eu-west-1`                                                         |
| Deployed    | Terraform state bucket, GitHub OIDC provider, 2 IAM roles, budget alarm             |
| CI          | Green                                                                               |

**Why this phase exists.** None of it shows up in the running product, and
everything after depends on it. I need somewhere safe to keep state, a way for CI
to reach AWS without storing credentials, an alarm if I leave something running,
and a written record of why each decision went the way it did. Doing this before
there is anything to lose is easier than retrofitting it.

## 1. Repository scaffolding

**Why first.** Every later phase adds to this skeleton. Adding linting, formatting
and a workspace layout to existing code is harder than starting with them. Getting
CI green on an empty repo also means that when it later goes red, the break is
mine.

What I set up:

- pnpm workspace (`package.json`, `pnpm-workspace.yaml`) covering `services/*` and `web`
- Shared strict `tsconfig.base.json`
- Prettier, EditorConfig, `.gitattributes`, `.nvmrc` on Node 24
- Conventional commits through `commitlint.config.mjs`
- MIT licence
- `Makefile` as the single documented interface, with a self-documenting `make help`
- Empty directories for later phases, each with a `.gitkeep` naming the phase that fills it

Reasons for the less obvious choices:

**Monorepo, not one repo per service.** Four services that deploy together and
share types are not four projects. A reviewer also gets the application, the
infrastructure and the pipeline in one clone. Recorded as ADR 0002.

**Makefile over a scripts directory.** One entry point, `make help` lists
everything, and it runs with no dependencies installed. The rule I set: if a README
ever tells me to run a raw command instead of a target, that is a bug in the
README.

**Conventional commits, enforced in CI.** Keeps the history machine readable, which
is what lets a release workflow derive versions and changelogs later.

**ADRs from the start.** Written when the decision is made rather than
reconstructed afterwards. It is the difference between saying I chose EKS and being
able to explain the argument against it.

## 2. Terraform bootstrap stack

Wrote `infra/bootstrap/`, the one stack that cannot use remote state, because it is
the stack that creates remote state. It provisions 13 resources.

**State bucket, 6 resources.** `shortlink-tfstate-727728513373`, with versioning,
AES256 encryption, public access blocked, a bucket policy denying non-TLS requests,
a lifecycle rule expiring old versions after 90 days, and `prevent_destroy`.

The name is derived rather than hardcoded: `"${var.project}-tfstate-${account_id}"`,
with the account ID coming from an `aws_caller_identity` data source. S3 bucket
names are unique across every AWS customer, so the account ID guarantees no
collision.

**GitHub OIDC, 6 resources.** An identity provider plus two roles:

- `shortlink-github-plan`, ReadOnly, assumable from any git ref including forks.
  Used by `terraform plan` on pull requests.
- `shortlink-github-apply`, AdministratorAccess, assumable only from
  `refs/heads/main`. A pull request cannot reach it.

The difference between the two is one condition in a trust policy. No access keys
exist anywhere, so none can leak.

**Budget alarm, 1 resource.** Alerts at 50% and 90% of actual spend and at 100% of
forecast. Forecast is the useful one, because it fires days before actual spend
would.

Also wrote ADRs 0001 to 0004 covering the decisions: EKS rather than
self-provisioned k3s, monorepo with an in-repo GitOps directory, the state
bootstrap approach, and ephemeral infrastructure.

## 3. First push, and three CI failures

**Why public from the start.** It ends up public anyway as a portfolio piece, and
starting public enforces the discipline immediately. No secret is ever temporarily
fine to commit.

CI failed three times before going green.

**No pnpm lockfile.** `actions/setup-node` with `cache: pnpm` requires
`pnpm-lock.yaml` to exist. Generated and committed it.

**Actions on the deprecated Node 20 runtime.** All four were a major version
behind. Bumped `checkout` v4 to v7, `setup-node` v4 to v7, `pnpm/action-setup` v4
to v6, `setup-terraform` v3 to v4.

**Terraform 1.16.0 does not exist.** I pinned it after seeing a `v1.16.0` git tag
on GitHub, but `setup-terraform` resolves binaries from `releases.hashicorp.com`,
which only had `1.16.0-rc2`. Latest stable was 1.15.9.

> Check `api.releases.hashicorp.com/v1/releases/terraform` for Terraform versions,
> not GitHub tags. The tag exists before the release is published.

Prettier also failed on five files. Ran `pnpm run format` and committed the result.

## 4. AWS account

Created the account on the paid plan. The free plan restricts you to
free-tier-eligible services, and EKS and NAT gateways are not eligible, so it would
have blocked the project at phase 04.

**Why IAM Identity Center rather than an IAM user.** An IAM user means an access
key pair in `~/.aws/credentials`, valid until manually revoked, which is the most
common way AWS credentials leak. Identity Center issues temporary credentials
through `aws sso login`, so nothing long lived sits on my laptop. It also keeps the
project consistent: the security story here is no static credentials anywhere, and
a permanent key on my own machine would be the one exception.

Console steps, in order:

1. **Root MFA.** Account name, top right, then Security credentials, then assign an
   MFA device. Stopped using root after that.
2. **IAM Identity Center, Enable.** Chose the organization instance and
   `eu-west-1`. An account instance cannot assign account-level permission sets,
   which is what I need. The region is effectively permanent, since changing it
   means deleting the instance and recreating everything in it. Enabling it creates
   an AWS Organization automatically.
3. **Users, Add user.** `pedro`, with a plus-aliased email so the root identity and
   the daily-use identity stay separable in my inbox.
4. **Groups, Create group.** `Administrators`, with the user as a member.
5. **Permission sets, Create, Predefined, `AdministratorAccess`.** Raised session
   duration from 1 hour to 12, because the default would have me reauthenticating
   in the middle of an apply.
6. **AWS accounts, tick the account, Assign users or groups, Groups tab.** Assigned
   the group, not the user.

**Why the group and not the user.** Ticking both creates two independent grants of
the same access. Removing myself from the group later would then revoke nothing,
because the direct assignment still stands. That is a leftover permission that is
easy to miss in an audit. Permission sets attach to groups, and membership is the
only lever.

Admin is right for now because this provisions VPCs, EKS and IAM. Phase 03 replaces
it with something scoped.

## 5. Local tooling

`sudo pacman -S terraform` failed with 404s from every mirror. The local package
database still listed `1.15.8-1`, which the mirrors had already deleted. Fixed with
a full sync:

```bash
sudo pacman -Syu
```

`-Syu`, never `-Sy`. Syncing the database without upgrading leaves you installing
packages built against libraries you have not updated, which is how Arch systems
break.

That gave Terraform 1.15.9, matching the CI pin exactly.

## 6. SSO profile, and a shell trap

```bash
aws configure sso     # profile: shortlink, region: eu-west-1
aws sts get-caller-identity
```

It returns an assumed-role session rather than a user, so there are no long-lived
credentials:

```
arn:aws:sts::727728513373:assumed-role/AWSReservedSSO_AdministratorAccess_.../pedro
```

Then `make bootstrap-plan` failed with "No valid credential sources found", even
though the CLI worked by hand. The cause: I had appended
`export AWS_PROFILE=shortlink` to `~/.bashrc`, but line 13 of that file is
`exec fish`, which replaces the bash process. Nothing after it ever runs. My
interactive shell is fish, where `export FOO=bar` is not valid syntax either.

Fixed by putting `AWS_PROFILE` in the project's `.env`, where the Makefile sources
it in bash regardless of my interactive shell, and where CI is unaffected because
it has no `.env` and authenticates through OIDC.

> A project-scoped `.env` beats a shell rc. It travels with the repo, it is
> documented in `.env.example`, and leaving the project directory leaves me with no
> AWS credentials by default. A global default profile is how people apply
> Terraform to the wrong account.

## 7. Splitting configuration from secrets

`.gitignore` originally blocked all `*.tfvars`. I changed that, because most tfvars
content is configuration worth versioning rather than secrets.

| Kind                                       | Where              | Committed   |
| ------------------------------------------ | ------------------ | ----------- |
| Region, project, repo slug, budget ceiling | `terraform.tfvars` | Yes         |
| Alert email, `AWS_PROFILE`                 | `.env`             | No          |
| Escape hatch for a secret-bearing tfvars   | `*.secret.tfvars`  | No, by name |

Committing tfvars makes each environment's settings reviewable in a pull request
instead of living only on my laptop. `.env.example` documents what `.env` needs, so
the requirement is not invisible to anyone cloning.

Marked `budget_notification_email` as `sensitive = true`, which redacts it from
plan output. Phase 03 posts plans as comments on public pull requests, so anything
sensitive has to stay out of them.

The Makefile loads `.env` before every Terraform command:

```make
define with_env
set -a; if [ -f $(ENV_FILE) ]; then . ./$(ENV_FILE); fi; set +a;
endef
```

The `if` is there so a missing `.env` does not fail the recipe on a shell error.
Without it I would get a complaint about a missing file instead of Terraform's
clear "no value for required variable".

## 8. Apply

```bash
make bootstrap-init
make bootstrap-plan     # Plan: 13 to add, 0 to change, 0 to destroy
make bootstrap-apply    # Apply complete! Resources: 13 added
```

Two things stood out reading the plan:

Most values printed as `(known after apply)`, because AWS assigns them at creation.
Terraform builds its dependency graph from exactly those unknown references.
`aws_s3_bucket_versioning` depends on the bucket because it references the bucket's
id, not because I wrote `depends_on`.

The budget `notification` blocks printed as "contents will not be displayed", which
is the `sensitive = true` working.

## 9. Migrating state into S3

The bootstrap stack ran its first apply on local state. With the bucket live, I
uncommented the backend block in `versions.tf`:

```hcl
backend "s3" {
  bucket       = "shortlink-tfstate-727728513373"
  key          = "bootstrap/terraform.tfstate"
  region       = "eu-west-1"
  encrypt      = true
  use_lockfile = true
}
```

```bash
terraform -chdir=infra/bootstrap init -migrate-state    # answer: yes
```

I had to run this directly rather than through `make bootstrap-init`, because the
Makefile passes `-input=false` and Terraform refuses to ask for migration approval
when input is disabled. That flag is correct for normal use, since it stops CI
hanging on a question nobody can answer, and the migration is a one-off.

`use_lockfile = true` is why there is no DynamoDB lock table. Native S3 state
locking went GA in Terraform 1.11, which is the floor in `required_version`.

Verified before deleting anything local:

```bash
aws s3 ls s3://shortlink-tfstate-727728513373/bootstrap/   # 34420 bytes
make bootstrap-plan                                        # No changes
rm infra/bootstrap/terraform.tfstate                       # 0-byte stub
```

**State is never committed.** I checked my own state file and the value marked
sensitive is stored in it as plaintext. `sensitive = true` only redacts console
output. In phase 03 the same file will hold the RDS master password. State is a
credential, not a source file. Covered by `*.tfstate`, `*.tfstate.*` and `*.tfplan`
in `.gitignore`.

## 10. Publishing role ARNs to GitHub

```fish
set -x AWS_PROFILE shortlink
cd infra/bootstrap
gh variable set AWS_PLAN_ROLE_ARN  --body (terraform output -raw github_plan_role_arn)
gh variable set AWS_APPLY_ROLE_ARN --body (terraform output -raw github_apply_role_arn)
gh variable set AWS_REGION         --body (terraform output -raw aws_region)
```

Variables, not secrets. A role ARN is an identifier, and it is useless without an
OIDC token that GitHub will only issue for this repository. Making it a secret
would mask it in logs and make pipeline debugging harder for no security gain.

Phase 03's workflow reads them as `${{ vars.AWS_PLAN_ROLE_ARN }}`.

## What is live

| Resource      | Identifier                                              |
| ------------- | ------------------------------------------------------- |
| State bucket  | `shortlink-tfstate-727728513373`                        |
| OIDC provider | `token.actions.githubusercontent.com`                   |
| Plan role     | `arn:aws:iam::727728513373:role/shortlink-github-plan`  |
| Apply role    | `arn:aws:iam::727728513373:role/shortlink-github-apply` |
| Budget alarm  | `shortlink-monthly`                                     |

## Notes for later

`git add -A --dry-run` shows exactly what would be committed. More reliable than
reasoning about ignore rules. My shell's `grep` is a wrapper that skips gitignored
files, and it gave me a false clean result once during a secret scan.

`git check-ignore -v FILE` says why a file is or is not ignored, with the rule and
line number.

Backend blocks cannot use variables. Terraform has to find state before it
evaluates any configuration, so the bucket name has to be a literal. That is why
the stack outputs a ready-made `backend_config` block to copy.

`default_tags` on the provider tags every resource automatically. Anything in the
console without `ManagedBy = terraform` was created by hand and probably should not
exist.

## Next: phase 01

Four services on Docker Compose: `svc-api`, `svc-redirect`, `svc-analytics`, and
the React dashboard. No AWS involvement, everything runs locally against Postgres,
Valkey and LocalStack.
