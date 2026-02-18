variable "project_name" {
  description = "Project name for naming resources"
  type        = string
}

variable "ami_id" {
  description = "Pinned AMI ID for EC2 instances"
  type        = string
}

variable "public_subnet_ids" {
  description = "Public subnet ID"
  type        = list(string)
}

variable "private_subnet_ids" {
  description = "Private subnet ID"
  type        = list(string)
}

variable "public_sg_id" {
  description = "Public security group ID"
  type        = string
}

variable "private_sg_id" {
  description = "Private security group ID"
  type        = string
}

variable "instance_profile_name" {
  description = "IAM instance profile name for EC2"
  type        = string
}

variable "tags" {
  description = "Common tags"
  type        = map(string)
  default     = {}
}
