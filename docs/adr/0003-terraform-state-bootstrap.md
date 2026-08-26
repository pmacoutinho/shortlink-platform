# 0003. A bootstrap stack owns remote state, using S3 native locking

- **Status:** Accepted
- **Date:** 2026-08-26

## Context

Terraform stores state remotely so it is durable, shared and locked against
concurrent writes. The remote backend is itself infrastructure, which creates
an ordering problem: the bucket holding state has to exist before any stack can
use it, including the stack that creates the bucket.

Separately, the standard S3 backend has historically needed a DynamoDB table
for locking. Terraform 1.11 made lockfile-based locking in S3 generally
available, removing that requirement.

## Options considered

**A. Create the bucket by hand,** with the console or a shell script, and start
Terraform after. Simple, and honest about the ordering. But the most
security-sensitive bucket in the account is then the one resource with no code
describing it, no review, and no record of its settings.

**B. A bootstrap stack on local state.** Terraform creates its own backend,
then migrates its state into the bucket it just made. Everything is described
in code, including the bucket. The awkwardness is confined to one stack and one
documented step.

**C. Keep DynamoDB for locking.** Well-trodden and works. But it is a second
resource to create, pay for and explain, and native locking now covers it.

## Decision

Option B, with native S3 locking (`use_lockfile = true`) and no DynamoDB table.
`infra/bootstrap` runs on a local backend for its first apply, then migrates.

The bucket is versioned, encrypted, TLS-only, blocked from public access, and
carries `prevent_destroy`.

## Consequences

The first apply is the only Terraform in the project that runs from a laptop
against local state. After migration, no state exists outside S3.

`terraform_version >= 1.11` becomes a hard floor for the whole project.

Destroying the bootstrap stack means destroying the state of everything else,
so `prevent_destroy` on the bucket is deliberate friction and removing it
should require thinking about it.

Old state versions are kept for 90 days, which makes recovery from a bad apply
a matter of restoring an object version.

## Revisit when

Another AWS account joins the project, or state needs a customer-managed KMS
key rather than SSE-S3.
