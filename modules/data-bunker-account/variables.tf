variable "lag_vault_name" {
  description = "Name of the AWS Backup logicially air-gapped vault."
  type        = string
  default     = "lag-example-vault"
}

variable "lag_vault_max_retention_days" {
  description = "Maximum retention in days in the LAG vault."
  type        = number
  default     = 7
}

variable "lag_vault_min_retention_days" {
  description = "Minimum retention in days in the LAG vault."
  type        = number
  default     = 7
}

variable "resource_share_name" {
  description = "Name of AWS RAM resource share for the LAG vault."
  type        = string
  default     = "data_bunker_resource_share"
}

variable "resource_share_external_principals" {
  description = "Allow sharing with principals outside of your organization"
  type        = bool
  default     = false
}
variable "data_bunker_account_id" {
  description = "The 12-digit AWS account ID for the central backup account"
  type        = string
  validation {
    condition     = can(regex("^\\d{12}$", var.data_bunker_account_id))
    error_message = "String must be a 12-digit number."
  }
}

variable "workload_account_id" {
  description = "The 12-digit AWS account ID for your target account"
  type        = string
  validation {
    condition     = can(regex("^\\d{12}$", var.workload_account_id))
    error_message = "String must be a 12-digit number."
  }
}

variable "recovery_account_id" {
  description = "The 12-digit AWS account ID for the recovery account"
  type        = string
  validation {
    condition     = can(regex("^\\d{12}$", var.recovery_account_id))
    error_message = "String must be a 12-digit number."
  }
}