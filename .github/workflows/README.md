# workflows

| Workflow | Trigger                | Does                                                                         |
| -------- | ---------------------- | ---------------------------------------------------------------------------- |
| `ci.yml` | push to main, every PR | Format, lint, typecheck, test, Terraform fmt/validate, commit message check. |

Arriving later:

| Workflow             | Phase | Does                                                                                      |
| -------------------- | ----- | ----------------------------------------------------------------------------------------- |
| `terraform-plan.yml` | 03    | Assumes the read-only OIDC role, plans changed stacks, comments the diff on the PR.       |
| `release.yml`        | 05    | Builds images, scans with Trivy, pushes to ECR, signs, writes the new tag into `deploy/`. |
| `load-smoke.yml`     | 07    | Short k6 run against a preview environment.                                               |
