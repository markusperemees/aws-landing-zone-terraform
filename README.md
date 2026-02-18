# AWS Landing Zone Terraform

Production-style Terraform project for provisioning a small AWS landing zone in a modular way.

## Overview

This repository deploys a baseline AWS environment for learning and portfolio use:

- Networking (VPC, public/private subnets, routing, NAT, security groups)
- IAM instance role/profile for EC2 (SSM + CloudWatch Agent policies)
- Logging baseline (CloudTrail to S3, VPC Flow Logs to CloudWatch)
- Cost guardrail (monthly AWS Budget with email alerts)
- Compute layer (public bastion + private EC2 instance)

## Architecture

```text
envs/dev
  -> modules/networking
  -> modules/iam
  -> modules/logging
  -> modules/budgets
  -> modules/compute
```

`envs/dev/main.tf` wires module outputs/inputs together.

## Architecture Diagram

![AWS Landing Zone Architecture](diagram/diagram.png)

## Module Summary

| Module | Purpose |
| --- | --- |
| `modules/networking` | VPC, subnets across 2-3 AZs, IGW, single NAT GW, route tables, SGs (SSH optional) |
| `modules/iam` | EC2 role + instance profile with `AmazonSSMManagedInstanceCore` and `CloudWatchAgentServerPolicy` |
| `modules/logging` | Multi-region CloudTrail + encrypted/versioned S3 bucket, VPC Flow Logs |
| `modules/budgets` | Monthly cost budget with 80% and 100% email notifications |
| `modules/compute` | Two EC2 instances (bastion/public + private) using a pinned `ami_id` |

## Prerequisites

- Terraform `>= 1.6.0`
- AWS account and credentials configured (AWS CLI profile or environment variables)
- Existing remote backend resources:
  - S3 bucket for state
  - DynamoDB table for state locking

Backend config lives in `envs/dev/backend.hcl`.

## Quick Start

```bash
cd envs/dev
cp terraform.tfvars.example terraform.tfvars
cp backend.hcl.example backend.hcl
```

Update `terraform.tfvars` with your values:

- `project_name`
- `ami_id` (pin a specific AMI for deterministic deploys, in the same region)
- `enable_ssh` (`false` by default)
- `allowed_ssh_cidr` (required only when `enable_ssh = true`)
- `budget_email`

Set real backend values in `backend.hcl`.

Then run:

```bash
terraform init -backend-config=backend.hcl
terraform plan
terraform apply
```

## Useful Outputs

After apply, Terraform prints:

- `vpc_id`
- `public_subnet_ids`
- `private_subnet_ids`
- `instance_profile_name`
- `cloudtrail_log_bucket_name`
- `vpc_flow_logs_log_group_name`
- `budget_name`
- `bastion_public_ip`
- `private_instance_id`

## Security and Cost Notes

- SSH is disabled by default (`enable_ssh = false`).
- If enabled, SSH to bastion is restricted by `allowed_ssh_cidr`.
- Private instance allows SSH only from the bastion security group.
- VPC Flow Logs retention is set to 7 days.
- VPC Flow Logs IAM permissions are scoped to the project log group.
- CloudTrail S3 objects are lifecycle-expired after 90 days.
- CloudTrail is configured as multi-region.
- Networking uses a single NAT Gateway (cost-effective, not multi-AZ HA).

## Cleanup

```bash
cd envs/dev
terraform destroy
```
