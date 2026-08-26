terraform {
  # 1.11 is the floor: native S3 state locking (`use_lockfile`) went GA there,
  # which is what lets every later stack skip the DynamoDB lock table.
  required_version = ">= 1.11.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }

  # This stack bootstraps its own backend, so it starts on local state.
  # After the first successful apply, uncomment the block below, run
  # `terraform init -migrate-state`, and the bootstrap stack moves into the
  # bucket it just created. See docs/adr/0003-terraform-state-bootstrap.md.
  #
  # backend "s3" {
  #   bucket       = "<state_bucket_name from outputs>"
  #   key          = "bootstrap/terraform.tfstate"
  #   region       = "eu-west-1"
  #   encrypt      = true
  #   use_lockfile = true
  # }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project   = var.project
      ManagedBy = "terraform"
      Stack     = "bootstrap"
    }
  }
}
