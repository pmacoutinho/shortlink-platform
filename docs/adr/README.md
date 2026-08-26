# Architecture Decision Records

One file per decision that was not obvious, written when the decision was made
rather than reconstructed afterwards.

An ADR is worth writing when a reasonable engineer could have chosen
differently. "We use TypeScript" is not an ADR. "We chose a managed control
plane over provisioning our own" is, because the other option was live and had
real arguments for it.

Records are immutable. When a decision changes, write a new ADR and mark the
old one superseded — the history of what you believed and when is the point.

## Index

| #                                            | Decision                                             | Status   |
| -------------------------------------------- | ---------------------------------------------------- | -------- |
| [0001](0001-managed-control-plane.md)        | EKS rather than self-provisioned k3s                 | Accepted |
| [0002](0002-monorepo-with-in-repo-gitops.md) | Monorepo, with the GitOps directory inside it        | Accepted |
| [0003](0003-terraform-state-bootstrap.md)    | Bootstrap stack owns remote state; S3 native locking | Accepted |
| [0004](0004-ephemeral-infrastructure.md)     | Infrastructure is ephemeral and priced hourly        | Accepted |

## Backlog

Decisions to record as they are made:

- Short code generation: Postgres sequence in base62, not random (phase 01)
- SQS at-least-once delivery and consumer idempotency (phase 01)
- Single NAT gateway across three AZs (phase 03)
- Permission boundary replacing `AdministratorAccess` on the apply role (phase 03)
- Karpenter spot-first NodePool and its disruption budget (phase 04)
- GitHub Actions as primary CI, Jenkins as a second track (phase 05b)
- SLO targets and error budget policy (phase 06)
