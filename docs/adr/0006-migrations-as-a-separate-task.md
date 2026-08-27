# 0006. Migrations run as a separate task, using dbmate

- **Status:** Accepted
- **Date:** 2026-08-27

## Context

The schema has to be created and evolved somewhere. Two questions come with that:
which tool, and when does it run.

The second question is the one that matters. From phase 02 the services run as
multiple replicas in Kubernetes, and from phase 04 the cluster is rebuilt
regularly, so migrations will run often and unattended.

## Options considered

**Where migrations run**

Running them at service startup is the common shortcut. It is also wrong here:
three replicas starting at once all try to migrate the same database, and the
result depends on locking behaviour nobody wants to reason about during a
deploy. It also couples schema changes to rollouts, so a failed migration takes
the service down rather than failing the deploy cleanly.

Running them as a separate task avoids both. In phase 02 that becomes a
Kubernetes Job that runs to completion before the rollout starts.

**Which tool**

| Tool              | Migrations are                     | Runs as          | Against it                                                                                                   |
| ----------------- | ---------------------------------- | ---------------- | ------------------------------------------------------------------------------------------------------------ |
| dbmate            | Plain SQL, up and down in one file | Static Go binary | Small feature set                                                                                            |
| golang-migrate    | Plain SQL, two files per change    | Static Go binary | Clunkier CLI, twice the files                                                                                |
| node-pg-migrate   | JS, TS or SQL                      | Node runtime     | Migration container needs the whole Node image                                                               |
| Prisma Migrate    | Generated from a schema file       | Node plus engine | It is an ORM. Adopting a query layer that is not wanted, and generated SQL is awkward for partitioned tables |
| Atlas             | Declarative schema, diffs computed | Static Go binary | Genuinely interesting, and a concept to learn in the phase that should be about the application              |
| Flyway, Liquibase | SQL or XML                         | JVM              | A JVM in the migration container for no benefit here                                                         |

## Decision

dbmate, with plain SQL migrations in `db/migrations`, run as an explicit task and
never at service startup.

Three things decided it. A static binary makes a small init container, which
matters once this is a Kubernetes Job. The schema needs raw SQL control for
partitioned tables and unique indexes that include the partition key, which
schema-generating tools handle badly. And SQL that is literally SQL is easier for
someone reading this repository than a schema DSL.

## Consequences

The same container image applies migrations locally through
`docker compose run --rm migrate up` and in the cluster as a Job. One mechanism,
two environments.

`db/schema.sql` is dumped automatically after every migration and committed. It
is the readable current state of the schema, useful for review, and never applied
directly.

Rollbacks are per migration through `migrate:down` sections. These are written,
but rolling back a migration that has dropped a column does not bring the data
back, so they are a development convenience rather than a production recovery
plan. Recovery in production is a restore from an RDS snapshot.

Migrations become a deployment step that can fail on its own. That is the point:
a failed migration should stop a rollout rather than crash-loop a service.

Atlas is the road not taken. Its declarative model is close to Terraform's and
would have paired well with the rest of the project. Worth revisiting if the
schema grows enough that hand-writing diffs becomes the slow part.

## Revisit when

The schema grows large enough that writing migrations by hand is a bottleneck, or
a second service needs its own database and the single migrations directory stops
making sense.
