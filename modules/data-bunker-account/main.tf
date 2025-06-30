terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">=4.27.0"
    }
  }
  required_version = ">= 1.3.6"
}

variable "data_bunker_account_id" {}
variable "workload_account_id" {}
variable "recovery_account_id" {}

resource "aws_backup_logically_air_gapped_vault" "central_lag_vault" {
  name               = var.lag_vault_name
  max_retention_days = var.lag_vault_max_retention_days
  min_retention_days = var.lag_vault_min_retention_days
}

resource "aws_backup_vault_policy" "lag_resrouce_policy" {
  backup_vault_name = aws_backup_logically_air_gapped_vault.central_lag_vault.name
  policy = jsonencode({
    "Version" : "2012-10-17",
    "Statement" : [
      {
        "Sid" : "Allow workload account to copy into vault",
        "Effect" : "Allow",
        "Principal" : {
          "AWS" : var.workload_account_id
        },
        "Action" : "backup:CopyIntoBackupVault",
        "Resource" : "*"
      },
    ]
  })
}

resource "aws_ram_resource_share" "lag_resource_share" {
  name                      = var.resource_share_name
  allow_external_principals = var.resource_share_external_principals
}

resource "aws_ram_principal_association" "lag_principal_association" {
  principal          = var.workload_account_id
  resource_share_arn = aws_ram_resource_share.lag_resource_share.arn
}

resource "aws_ram_resource_association" "lag_resource_association" {
  resource_arn       = aws_backup_logically_air_gapped_vault.central_lag_vault.arn
  resource_share_arn = aws_ram_resource_share.lag_resource_share.arn
}

resource "aws_ram_principal_association" "lag_recovery_account_association" {
  principal          = var.recovery_account_id
  resource_share_arn = aws_ram_resource_share.lag_resource_share.arn
}
