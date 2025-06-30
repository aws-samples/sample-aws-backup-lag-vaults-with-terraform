output "lag_vault_arn" {
  description = "ARN of the logically air-gapped vault in the data bunker account."
  value       = aws_backup_logically_air_gapped_vault.central_lag_vault.arn
}
