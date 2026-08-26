output "state_bucket_name" {
  description = "Terraform state bucket. Put this in every other stack's backend block."
  value       = aws_s3_bucket.state.id
}

output "aws_region" {
  description = "Region every stack deploys into."
  value       = var.aws_region
}

output "account_id" {
  description = "AWS account this project lives in."
  value       = local.account_id
}

output "github_plan_role_arn" {
  description = "Role assumed by pull-request Terraform plans. Set as GH variable AWS_PLAN_ROLE_ARN."
  value       = aws_iam_role.github_plan.arn
}

output "github_apply_role_arn" {
  description = "Role assumed by main-branch applies. Set as GH variable AWS_APPLY_ROLE_ARN."
  value       = aws_iam_role.github_apply.arn
}

output "backend_config" {
  description = "Paste this into the backend block of the next stack you write."
  value       = <<-EOT
    backend "s3" {
      bucket       = "${aws_s3_bucket.state.id}"
      key          = "<stack-name>/terraform.tfstate"
      region       = "${var.aws_region}"
      encrypt      = true
      use_lockfile = true
    }
  EOT
}
