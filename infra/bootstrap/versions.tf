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

  # This stack creates the bucket it stores its own state in, so its first
  # apply ran on a local backend. The state now lives in that bucket. Backend
  # blocks cannot use variables, so the name is a literal. See ADR 0003.
  backend "s3" {
    bucket       = "shortlink-tfstate-727728513373"
    key          = "bootstrap/terraform.tfstate"
    region       = "eu-west-1"
    encrypt      = true
    use_lockfile = true
  }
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
