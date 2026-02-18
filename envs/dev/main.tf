terraform {
  required_version = ">= 1.6.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {}
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = local.tags
  }
}

locals {
  tags = merge(
    var.tags,
    {
      Project   = var.project_name
      ManagedBy = "terraform"
    }
  )
}

module "network" {
  source = "../../modules/networking"

  project_name     = var.project_name
  vpc_cidr         = var.vpc_cidr
  az_count         = var.az_count
  tags             = local.tags
  enable_ssh       = var.enable_ssh
  allowed_ssh_cidr = var.allowed_ssh_cidr
}

module "iam" {
  source = "../../modules/iam"

  project_name = var.project_name
  tags         = local.tags
}

module "logging" {
  source = "../../modules/logging"

  project_name = var.project_name
  vpc_id       = module.network.vpc_id
  tags         = local.tags
}

module "budget" {
  source = "../../modules/budgets"

  project_name  = var.project_name
  budget_amount = var.budget_amount
  budget_email  = var.budget_email
  tags          = local.tags
}

module "compute" {
  source = "../../modules/compute"

  project_name = var.project_name
  ami_id       = var.ami_id

  public_subnet_ids  = module.network.public_subnet_ids
  private_subnet_ids = module.network.private_subnet_ids
  public_sg_id       = module.network.public_sg_id
  private_sg_id      = module.network.private_sg_id

  instance_profile_name = module.iam.instance_profile_name

  tags = local.tags
}
