variable "project" {
  description = "Project slug, used to name and tag every resource."
  type        = string
  default     = "shortlink"
}

variable "aws_region" {
  description = "Region for the state bucket and every other stack."
  type        = string
  default     = "eu-west-1"
}

variable "github_repository" {
  description = "GitHub repo allowed to assume the deploy roles, as owner/name."
  type        = string

  validation {
    condition     = can(regex("^[A-Za-z0-9_.-]+/[A-Za-z0-9_.-]+$", var.github_repository))
    error_message = "Must be in owner/name form, for example pmacoutinho/shortlink-platform."
  }
}

variable "budget_limit_usd" {
  description = "Monthly spend ceiling. Alerts fire, nothing is blocked."
  type        = string
  default     = "20"
}

variable "budget_notification_email" {
  description = "Where budget alerts are sent. Supplied via TF_VAR_ from .env, never committed."
  type        = string
  sensitive   = true

  validation {
    condition     = can(regex("^[^@\\s]+@[^@\\s]+\\.[^@\\s]+$", var.budget_notification_email))
    error_message = "Must be a valid email address."
  }
}

variable "state_bucket_name" {
  description = "Terraform state bucket name. Empty means derive one from the account ID, which keeps it globally unique."
  type        = string
  default     = ""
}
