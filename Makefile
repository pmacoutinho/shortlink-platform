# shortlink-platform
#
# Every workflow in this project has a make target. If a README ever tells you
# to run a raw command instead, that is a bug in the README.
#
# Targets arrive with the phase that needs them:
#   phase 00  install, fmt, lint, bootstrap-*
#   phase 01  dev, dev-down, test-integration
#   phase 02  kind-up, kind-down, helm-lint
#   phase 03  plan, apply
#   phase 04  up, down
#   phase 07  load-test, chaos

SHELL := /usr/bin/env bash
.DEFAULT_GOAL := help
.PHONY: help install fmt fmt-check lint typecheck test tf-fmt tf-fmt-check tf-validate \
        bootstrap-init bootstrap-plan bootstrap-apply bootstrap-destroy check

BOOTSTRAP_DIR := infra/bootstrap
ENV_FILE     := .env

# Secrets reach Terraform as TF_VAR_* from .env, which is gitignored. tfvars
# files are committed and hold configuration only. `set -a` exports everything
# the file sets; the `if` keeps a missing .env from failing the recipe, so the
# error you get is Terraform's clear "no value for required variable" rather
# than a shell error about a missing file.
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
