variable "key_deletion_window_in_days" {
  description = "Duration in days after which the key is deleted after destruction of the resource. Must be between 7 and 30 days."
  type        = number
  default     = 30
}

variable "enable_key_rotation" {
  description = "Specifies whether key rotation is enabled"
  type        = bool
  default     = true
}

variable "local_key_alias" {
  description = "The display name of the KMS key. The name must start with the word \"alias\" followed by a forward slash (alias/)."
  type        = string
  default     = "alias/LocalVaultKey"
}

variable "tags" {
  description = "Tags that should be applied to reosurces"
  type        = map(string)
  default = {
    backup-terraform = "enabled"
  }
}

variable "backup_operator_role_name" {
  description = "The name of the IAM role that should be used for backup operations"
  type        = string
  default     = "BackupOperatorRole"
}

variable "restore_operator_role_name" {
  description = "The name of the IAM role that should be used for restore operations"
  type        = string
  default     = "RestoreOperatorRole"
}

variable "local_vault_name" {
  description = "The name of the member backup account local vault"
  type        = string
  default     = "backup-terraform-localvault"
}

variable "backup_selection_tag" {
  description = "Tag configuration for AWS backup resources assignment."
  type = object({
    type  = string
    key   = string
    value = string
  })
  default = {
    type  = "STRINGEQUALS"
    key   = "terraform-backup-enabled"
    value = "true"
  }
}

#  Variables for the backup plan
variable "backup_plan_name" {
  description = "Name of the backup plan in the workload account."
  type        = string
  default     = "Hourly_EC2_backup_plan"
}

variable "backup_plan_rule_name" {
  description = "Name of the rule created for the backup plan."
  type        = string
  default     = "hourly_backup_rule"
}

variable "backup_plan_rule_cron" {
  description = "Cron expression used in the backup rule."
  type        = string
  default     = "cron(30 0/1 ? * * *)"
}

variable "backup_plan_rule_timezone" {
  description = "Timezone for backup rule cron expression."
  type        = string
  default     = "Europe/Paris"
}

variable "backup_plan_rule_start" {
  description = "Start window for the backup rule, in minutes."
  type        = number
  default     = 60
}

variable "backup_plan_rule_completion" {
  description = "Completion window for the backup rule, in minutes."
  type        = number
  default     = 120
}

variable "backup_plan_rule_local_delete" {
  description = "Lifecycle rule to delete the local retention point after a number of days."
  type        = number
  default     = 7
}

variable "backup_plan_rule_copy_delete" {
  description = "Lifecycle rule for the copy action to delete retention point after a number of days."
  type        = number
  default     = 7
}

variable "backup_selection_name" {
  description = "Name of backup plan resources assignment."
  type        = string
  default     = "backup_tag_enabled_resources"
}
variable "lag_vault_arn" {
  description = "ARN of the logically air-gapped vault in the data bunker account"
  type        = string
}

variable "workload_account_id" {
  description = "The 12-digit AWS account ID for your target account"
  type        = string
  validation {
    condition     = can(regex("^\\d{12}$", var.workload_account_id))
    error_message = "String must be a 12-digit number."
  }
}

variable "data_bunker_account_id" {
  description = "The 12-digit AWS account ID for the central backup account"
  type        = string
  validation {
    condition     = can(regex("^\\d{12}$", var.data_bunker_account_id))
    error_message = "String must be a 12-digit number."
  }
}

variable "org_id" {
  description = "The ID associated with your organization in AWS Organizations"
  type        = string
}