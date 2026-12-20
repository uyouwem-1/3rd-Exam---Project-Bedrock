terraform {
  required_version = ">= 1.11"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project = "barakat-2026-capstone"
    }
  }

  custom_ca_bundle              = var.use_emulator ? var.emulator_ca_file : null
  shared_credentials_files      = var.use_emulator ? [var.emulator_credentials_file] : null
  skip_credentials_validation = var.use_emulator ? true : null
  skip_metadata_api_check     = var.use_emulator ? true : null
  skip_region_validation        = var.use_emulator ? true : null

  dynamic "endpoints" {
    for_each = var.use_emulator ? [1] : []
    content {
      ec2            = var.emulator_endpoint
      eks            = var.emulator_endpoint
      ecr            = var.emulator_endpoint
      elasticache    = var.emulator_endpoint
      iam            = var.emulator_endpoint
      secretsmanager = var.emulator_endpoint
      sts            = var.emulator_endpoint
    }
  }
}
