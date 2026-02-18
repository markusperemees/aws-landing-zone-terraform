output "vpc_id" {
  description = "VPC ID"
  value       = module.network.vpc_id
}

output "public_subnet_ids" {
  description = "Public subnet IDs"
  value       = module.network.public_subnet_ids
}

output "private_subnet_ids" {
  description = "Private subnet IDs"
  value       = module.network.private_subnet_ids
}

output "nat_gateway_ids" {
  description = "NAT Gateway IDs"
  value       = module.network.nat_gateway_ids
}

output "instance_profile_name" {
  description = "EC2 instance profile name"
  value       = module.iam.instance_profile_name
}

output "cloudtrail_log_bucket_name" {
  description = "S3 bucket name for CloudTrail logs"
  value       = module.logging.cloudtrail_bucket_name
}

output "vpc_flow_logs_log_group_name" {
  description = "CloudWatch Log Group name for VPC Flow Logs"
  value       = module.logging.vpc_flow_logs_log_group_name
}

output "budget_name" {
  description = "AWS Budget name"
  value       = module.budget.budget_name
}

output "bastion_public_ip" {
  description = "Bastion instance public IP for testing"
  value       = module.compute.bastion_public_ip
}

output "private_instance_id" {
  description = "Private instance ID"
  value       = module.compute.private_instance_id
}