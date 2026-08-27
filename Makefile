# shortlink-platform
#
# Every workflow in this project has a make target. A README that gives a raw
# command instead of a target is a bug in the README.
#
# Targets arrive with the phase that needs them:
#   phase 00  install, fmt, lint, bootstrap-*
#   phase 01  dev, dev-down, dev-clean, migrate, psql
#   phase 02  kind-up, kind-down, helm-lint
#   phase 03  plan, apply
#   phase 04  up, down
#   phase 07  load-test, chaos

SHELL := /usr/bin/env bash
.DEFAULT_GOAL := help
.PHONY: help install fmt fmt-check lint typecheck test tf-fmt tf-fmt-check tf-validate \
        bootstrap-init bootstrap-plan bootstrap-apply bootstrap-destroy check \
        dev dev-down dev-clean dev-logs dev-ps migrate migrate-down migrate-new psql

BOOTSTRAP_DIR := infra/bootstrap
ENV_FILE     := .env

# Secrets reach Terraform as TF_VAR_* from .env, which is gitignored. tfvars
# files are committed and hold configuration only. `set -a` exports everything
# the file sets; the `if` keeps a missing .env from failing the recipe, so a
# missing value surfaces as Terraform's "no value for required variable"
# rather than a shell error about a missing file.
define with_env
set -a; if [ -f $(ENV_FILE) ]; then . ./$(ENV_FILE); fi; set +a;
endef

## ---------------------------------------------------------------- meta

help: ## Show this help
	@grep -hE '^[a-zA-Z_-]+:.*?## .*$$' $(MAKEFILE_LIST) \
		| awk 'BEGIN {FS = ":.*?## "}; {printf "  \033[36m%-22s\033[0m %s\n", $$1, $$2}'

check: fmt-check lint typecheck test tf-fmt-check ## Everything CI runs, locally

## ---------------------------------------------------------------- app

install: ## Install workspace dependencies
	pnpm install

fmt: ## Format all source
	pnpm run format

fmt-check: ## Verify formatting without writing
	pnpm run format:check

lint: ## Lint every workspace package
	pnpm run lint

typecheck: ## Typecheck every workspace package
	pnpm run typecheck

test: ## Run unit tests
	pnpm run test

## ---------------------------------------------------------------- dev stack
## Postgres, Valkey and LocalStack. Nothing here touches AWS.

dev: ## Bring up local dependencies and apply migrations
	@docker compose up -d --wait postgres valkey localstack
	@$(MAKE) --no-print-directory migrate
	@echo
	@echo "  postgres    localhost:5432   shortlink/dev"
	@echo "  valkey      localhost:6379"
	@echo "  localstack  localhost:4566   queue: shortlink-clicks"

dev-down: ## Stop the local stack, keep the database volume
	@docker compose down

dev-clean: ## Stop the local stack and delete the database volume
	@docker compose down --volumes

dev-logs: ## Tail logs from every local service
	@docker compose logs -f

dev-ps: ## Show local service status
	@docker compose ps

psql: ## Open a psql shell on the local database
	@docker compose exec postgres psql -U shortlink -d shortlink

## ---------------------------------------------------------------- migrations
## dbmate, plain SQL in db/migrations. Run as a task, never at service startup:
## three replicas racing to migrate the same database on every deploy is how
## that goes wrong. Phase 02 runs the same image as a Kubernetes Job.

migrate: ## Apply pending migrations
	@docker compose run --rm migrate up

migrate-down: ## Roll back the most recent migration
	@docker compose run --rm migrate down

migrate-new: ## Create a migration: make migrate-new NAME=add_something
	@test -n "$(NAME)" || { echo "usage: make migrate-new NAME=add_something"; exit 1; }
	@docker compose run --rm migrate new $(NAME)

## ---------------------------------------------------------------- terraform

tf-fmt: ## Rewrite Terraform files to canonical format
	terraform fmt -recursive infra/

tf-fmt-check: ## Verify Terraform formatting without writing
	terraform fmt -check -recursive infra/

tf-validate: ## Validate the bootstrap configuration
	cd $(BOOTSTRAP_DIR) && terraform init -backend=false -input=false && terraform validate

## ---------------------------------------------------------------- bootstrap
## One-time, run before anything else exists. Creates the Terraform state
## bucket, the GitHub OIDC trust, and the budget alarm. See docs/adr/0003.

bootstrap-init: ## Initialise the bootstrap stack (local state)
	@$(with_env) cd $(BOOTSTRAP_DIR) && terraform init -input=false

bootstrap-plan: ## Show what the bootstrap stack would create
	@$(with_env) cd $(BOOTSTRAP_DIR) && terraform plan -input=false

bootstrap-apply: ## Create the state bucket, OIDC provider and budget alarm
	@$(with_env) cd $(BOOTSTRAP_DIR) && terraform apply -input=false

bootstrap-destroy: ## Tear the bootstrap stack down (empty the bucket first)
	@$(with_env) cd $(BOOTSTRAP_DIR) && terraform destroy -input=false
