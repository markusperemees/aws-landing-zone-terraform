variable "aws_region" {
  description = "AWS region for resources"
  type        = string
  default     = "eu-north-1"
}

variable "project_name" {
  description = "Project name for the AWS resources"
  type        = string
}

variable "vpc_cidr" {
  description = "CIDR block for VPC"
  type        = string
  default     = "10.0.0.0/16"
}

variable "az_count" {
  description = "Number of AZs to use (2-3 recommended)"
  type        = number
  default     = 2

  validation {
    condition     = var.az_count >= 2 && var.az_count <= 3
    error_message = "az_count must be 2 or 3."
  }
}

variable "allowed_ssh_cidr" {
  description = "CIDR allowed to SSH (required only when enable_ssh=true)"
  type        = string
  default     = null

  validation {
    condition     = var.enable_ssh ? can(cidrnetmask(var.allowed_ssh_cidr)) : true
    error_message = "When enable_ssh=true, allowed_ssh_cidr must be a valid CIDR (e.g. 1.2.3.4/32)."
  }
}

variable "enable_ssh" {
  description = "Enable SSH ingress to bastion from allowed_ssh_cidr"
  type        = bool
  default     = false
}

variable "ami_id" {
  description = "Pinned AMI ID for EC2 instances (deterministic deploys)"
  type        = string

  validation {
    condition     = can(regex("^ami-[0-9a-fA-F]{8,17}$", var.ami_id))
    error_message = "ami_id must look like a valid AMI ID (e.g. ami-0123456789abcdef0)."
  }
}

variable "tags" {
  description = "Common tags to apply to resources"
  type        = map(string)
  default     = { Environment = "dev" }
}

variable "budget_amount" {
  description = "Monthly budget limit in USD"
  type        = string
  default     = "10"
}

variable "budget_email" {
  description = "Email address for budget alerts"
  type        = string

  validation {
    condition     = can(regex("^[^@]+@[^@]+$", var.budget_email))
    error_message = "budget_email must be a valid email address."
  }
}
