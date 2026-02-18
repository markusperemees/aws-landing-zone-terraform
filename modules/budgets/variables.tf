variable "project_name" {
  description = "Project name for the AWS resources"
  type        = string
}

variable "tags" {
  description = "Common tags to apply to resources"
  type        = map(string)
  default     = {}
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