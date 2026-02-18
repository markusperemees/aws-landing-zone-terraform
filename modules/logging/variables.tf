variable "project_name" {
  description = "Project name for naming resources"
  type        = string
}

variable "tags" {
  description = "Common tags to apply to resources"
  type        = map(string)
  default     = {}
}

variable "vpc_id" {
  description = "VPC ID for Flow Logs"
  type        = string
}