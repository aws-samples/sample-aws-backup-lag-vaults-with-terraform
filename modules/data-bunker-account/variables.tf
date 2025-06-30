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
