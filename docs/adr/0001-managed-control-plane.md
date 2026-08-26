# 0001. EKS rather than a self-provisioned k3s cluster

- **Status:** Accepted
- **Date:** 2026-08-26

## Context

This project is a portfolio piece for DevOps roles, so the cluster choice is
read by two audiences at once: it has to be technically defensible, and it has
to be legible to someone scanning a CV against a job description.

It also has to be affordable. The cluster is paid for personally, out of an
account with no company behind it.

Two things were already fixed before this decision. The infrastructure is
ephemeral — the cluster exists while work is happening and is destroyed after.
And the workloads are packaged as Helm charts that must run unchanged on a
local kind cluster, which means nothing above the cluster layer may assume a
particular cloud.

## Options considered

**A. k3s on EC2, self-provisioned.** Terraform plus cloud-init on a spot
autoscaling group. Around $25/month if left running permanently, which is
cheap enough to keep a live URL on a CV. Provisioning the control plane by
hand demonstrates more raw infrastructure skill than consuming a managed one,
and getting IAM roles for service accounts working means publishing an OIDC
discovery document to S3 and registering it as an identity provider — a
genuinely interesting piece of work.

Against it: "EKS" appears in AWS job descriptions and "k3s" does not. It also
means owning control plane availability, which is real operational surface for
a project whose subject is the platform around the cluster, not the cluster.

**B. EKS.** A managed control plane at $0.10/hour, with Karpenter, EKS Pod
Identity and the AWS Load Balancer Controller available as first-class
integrations. Those three are the specific things AWS-shaped job postings ask
for. Left running it costs roughly $145/month, which is unaffordable.

Priced by the hour instead — which is what "ephemeral" actually means — it is
about $0.20/hour all in, or under a dollar for an evening's work. The monthly
figure only applies to a mistake.

## Decision

EKS, with a small managed node group for system workloads and Karpenter for
everything else.

k3s is kept as an optional later phase that stands the same platform up on a
second cluster type, selected by one variable. If the Helm charts are genuinely
cluster-agnostic that phase costs about a day, and it earns a portability claim
that neither cluster makes on its own.

## Consequences

Teardown discipline stops being hygiene and becomes load-bearing. `make down`
is written in the same phase as `make up`, not later, and it has to destroy
cleanly on the first attempt — Karpenter nodes and controller-created load
balancers both orphan themselves if the dependency ordering is wrong, and
orphans keep billing after `terraform destroy` reports success.

Cost is reported per hour throughout the project, not per month. Per-month
framing describes a scenario that should never happen.

Metrics history does not survive a teardown, so dashboards are exported as
images before the cluster is destroyed.

The IRSA-by-hand work from option A is lost. Pod Identity does the same job in
about four lines, which is the correct trade for the project but is less
interesting to write about.

## Revisit when

A permanently-live URL becomes worth more than the hourly saving, or the
managed control plane's cost stops being trivially avoidable. Both point at
the k3s phase rather than at reversing this.
