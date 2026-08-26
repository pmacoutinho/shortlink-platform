# shortlink-platform

A URL shortener with click analytics, used as the vehicle for a cloud-native
platform on AWS: Terraform-provisioned infrastructure, EKS with Karpenter,
GitOps delivery through Argo CD, and an observability stack with real SLOs.

> **Status: phase 00 of 09.** Scaffolding and the Terraform bootstrap stack.
> Nothing is deployed yet. This README grows with each phase and gets its
> proper introduction — diagram first, load-test numbers second — in phase 09.

## The idea

A shortener is small enough that the application stays out of the way, and
interesting enough that the platform has something to say. It has a read-heavy
hot path where latency matters, and a write-heavy analytics path where
throughput matters. Those pull in opposite directions, and splitting them is
the central design decision.

```
visitor ──▶ ALB ──▶ svc-redirect ──▶ Valkey (hit) ──▶ 302
                          │           RDS   (miss)
                          └──▶ SQS ──▶ svc-analytics ──▶ rollups ──▶ svc-api ──▶ dashboard
```

The redirect never waits on a write.

## Infrastructure is ephemeral

The cluster exists while work is happening and is destroyed afterwards. Roughly
$0.20/hour while up, about $1/month torn down. `make down` is not hygiene here,
it is what makes the design affordable — see
[ADR 0004](docs/adr/0004-ephemeral-infrastructure.md).

## Getting started

### Prerequisites

| Tool      | Version    | Notes                                          |
| --------- | ---------- | ---------------------------------------------- |
| Node      | 24+        | `.nvmrc` pins the target                       |
| pnpm      | 11+        | `npm install -g pnpm`                          |
| Terraform | 1.11+      | 1.11 is a hard floor — native S3 state locking |
| AWS CLI   | 2.x        |                                                |
| Docker    | any recent |                                                |
| kubectl   | 1.31+      | from phase 02                                  |

### First run

```bash
make install          # workspace dependencies
make check            # everything CI runs
```

### Bootstrap AWS

Once, before any other stack exists. See
[`infra/bootstrap/README.md`](infra/bootstrap/README.md).

```bash
cp .env.example .env && $EDITOR .env    # your budget alert address

make bootstrap-init
make bootstrap-plan
make bootstrap-apply
```

Configuration lives in `infra/bootstrap/terraform.tfvars`, which is committed.
Only secrets go in `.env`, which is not — the Makefile sources it before every
Terraform command.

## Layout

```
services/     api · redirect · analytics · shared        (phase 01)
web/          React dashboard                            (phase 01)
infra/        bootstrap · modules · envs                 (phase 00, 03, 04)
deploy/       Helm charts and Argo applications          (phase 02, 05)
ci/           Jenkins configuration as code              (phase 05b)
load/         k6 scenarios and chaos templates           (phase 07)
docs/adr/     architecture decision records              (ongoing)
```

## Documentation

- [Architecture decision records](docs/adr/) — why things are the way they are
- [Bootstrap stack](infra/bootstrap/README.md) — state, OIDC, budget alarm
- [Workflows](.github/workflows/README.md) — what CI does and when

## Build phases

|     | Phase             | Delivers                                                      |
| --- | ----------------- | ------------------------------------------------------------- |
| ✅  | 00 Ground rules   | Repo, CI skeleton, Terraform bootstrap, first ADRs            |
|     | 01 Application    | Four services on Docker Compose, tested and instrumented      |
|     | 02 Containers     | Distroless images, Helm chart, running on kind                |
|     | 03 AWS foundation | VPC, RDS, SQS, ECR, DNS as hand-written modules               |
|     | 04 Cluster        | EKS, Karpenter, Pod Identity, addons, `make up` / `make down` |
|     | 05 Delivery       | GitHub Actions to ECR, Argo CD reconciling `deploy/`          |
|     | 05b Jenkins       | A second pipeline, entirely in JCasC                          |
|     | 06 Observability  | Prometheus, Grafana, Loki, OpenTelemetry, SLOs                |
|     | 07 Proof          | k6 load tests, KEDA, spot-interruption chaos                  |
|     | 08 Portability    | The same platform on k3s, one variable                        |
|     | 09 Packaging      | README, diagrams, runbook, demo                               |

## Licence

MIT — see [LICENSE](LICENSE).
