variable "workload_account_id" {
  description = "The 12-digit AWS account ID for your target account"
  type        = string
  default     = ""
  validation {
    condition     = can(regex("^\\d{12}$", var.workload_account_id))
    error_message = "String must be a 12-digit number."
  }
}

variable "data_bunker_account_id" {
  description = "The 12-digit AWS account ID for the central backup account"
  type        = string
  default     = ""
  validation {
    condition     = can(regex("^\\d{12}$", var.data_bunker_account_id))
    error_message = "String must be a 12-digit number."
  }
}

variable "recovery_account_id" {
  description = "The 12-digit AWS account ID for the recovery account"
  type        = string
  default     = ""
  validation {
    condition     = can(regex("^\\d{12}$", var.recovery_account_id))
    error_message = "String must be a 12-digit number."
  }
}

variable "org_id" {
  description = "The ID associated with your organization in AWS Organizations"
  type        = string
}

variable "aws_region" {
  description = "AWS region to deploy backup resources in."
  type        = string
}