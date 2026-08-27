# 0002. Monorepo, with the GitOps directory inside it

- **Status:** Accepted
- **Date:** 2026-08-26

## Context

Argo CD reconciles a Git directory against the cluster. That directory can live
in the application repository or in a separate configuration repository. The
orthodox GitOps answer is a separate repo.

This repository is also a portfolio artifact, which is an unusual constraint: a
reviewer spends about ninety seconds on it and will not clone a second repo.

## Options considered

**A. Separate config repo.** The conventional split. A CI job in the app repo
commits image tags into the config repo. Clean blast-radius separation, since a
deploy cannot be caused by an accidental app-code merge, and it scales to many
teams sharing one platform.

Against it: two repositories to read, two to clone, and a cross-repo commit
that needs a token with write access to the other repo. That token is the one
long-lived credential the rest of this design has been careful to avoid.

**B. `deploy/` inside the monorepo.** Argo watches a path in this repo. One
clone shows the application, the infrastructure and the delivery configuration
together. The image-tag commit is a normal commit by the same workflow, needing
no cross-repo credential.

Against it: an application change and a deployment change can land in one
commit, and the separation of concerns is a convention rather than a boundary.

## Decision

Monorepo, with `deploy/` watched by Argo CD.

## Consequences

The tag-bump commit lands in the same repo that CI runs in, so it must be
marked to skip CI or the pipeline will trigger itself in a loop. This is the
one real trap of the choice and it is worth a comment in the workflow.

Reviewability is the thing gained, and for this project it is worth more than
the boundary given up. That is a portfolio judgement, not a general one. At a
real organisation with several teams on one platform, option A is right,
and saying so in an interview is the point of having written this down.

## Revisit when

More than one application deploys to this platform, or anyone other than the
author gains commit access.
