variable "project_name" {
  type = string
}

variable "vpc_cidr" {
  type = string
}

variable "az_count" {
  type    = number
  default = 2

  validation {
    condition     = var.az_count >= 2 && var.az_count <= 3
    error_message = "az_count must be 2 or 3."
  }
}

variable "tags" {
  type    = map(string)
  default = {}
}

variable "enable_ssh" {
  description = "Whether to allow SSH into public SG"
  type        = bool
  default     = false
}

variable "allowed_ssh_cidr" {
  description = "CIDR allowed to SSH (required if enable_ssh=true)"
  type        = string
  default     = null

  validation {
    condition     = var.enable_ssh ? can(cidrnetmask(var.allowed_ssh_cidr)) : true
    error_message = "When enable_ssh=true, allowed_ssh_cidr must be a valid CIDR."
  }
}
