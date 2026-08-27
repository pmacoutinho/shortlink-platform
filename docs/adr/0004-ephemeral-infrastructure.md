# 0004. Infrastructure is ephemeral, and cost is measured per hour

- **Status:** Accepted
- **Date:** 2026-08-26

## Context

The platform runs in a personal AWS account. Left running continuously it
costs roughly $145/month, dominated by the EKS control plane, the NAT gateway
and the load balancer, none of which get cheaper when idle.

The project also needs to be demonstrable to someone who is not the author,
which normally argues for keeping it live.

## Options considered

**A. Keep it running.** A permanent URL to put on a CV. Costs about $145/month
indefinitely, for something that receives essentially no traffic.

**B. Destroy it between sessions.** About $0.20/hour while up, so roughly $9 in
a month with forty hours of work in it, and about $1/month when fully torn
down. No live URL.

**C. A cheaper permanent variant.** k3s on spot, or Fargate without a cluster.
Around $25/month, but it gives up the managed-cluster material that is the
point of the project. Covered by ADR 0001.

## Decision

Option B. The platform exists while work is happening and is destroyed
afterwards. A static page on S3 and CloudFront, costing cents, holds the
architecture diagram, dashboard screenshots, load-test results and a demo
video, so there is always something live to link to.

Cost is stated per hour in all documentation.

## Consequences

`make up` and `make down` are the primary interface to the project and both are
built in phase 04. Teardown must be reliable on the first attempt: resources
created by in-cluster controllers rather than by Terraform, such as Karpenter
nodes and load balancers from the ALB controller, orphan themselves under the wrong
dependency ordering, and orphans keep billing after `destroy` reports success.
Early teardowns are verified against the console rather than trusted.

Argo CD must be able to reconstitute the entire platform on a fresh cluster
with no manual steps. This is a stronger property than most production GitOps
setups have, and it is a direct consequence of tearing down constantly.

Nothing stateful may live only in the cluster. Postgres is RDS, and RDS is in a
separate state file from the cluster so it survives independently.

Metrics and logs do not survive teardown. Dashboards are exported as images
before destroying, and long-lived history would need remote-write to an
external store.

"Reproducible from zero in one command" replaces "here is a live URL" as the
project's headline claim. It is a stronger claim, but only if it stays true,
so `make up` from an empty account is tested periodically rather than assumed.

## Revisit when

The project stops being actively developed and a permanently live demo becomes
worth more than the saving, at which point the k3s variant in ADR 0001 is the
cheaper way to get one.
