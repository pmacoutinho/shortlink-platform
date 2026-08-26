# Committed on purpose: this is configuration, not secrets.
# The one secret-ish value, budget_notification_email, comes from .env
# at the repo root as TF_VAR_budget_notification_email.

# GitHub repo allowed to assume the deploy roles.
github_repository = "pmacoutinho/shortlink-platform"

project          = "shortlink"
aws_region       = "eu-west-1"
budget_limit_usd = "10"
