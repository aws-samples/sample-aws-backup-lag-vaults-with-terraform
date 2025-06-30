module "data_bunker_account" {
  source                 = "./modules/data-bunker-account"
  data_bunker_account_id = var.data_bunker_account_id
  workload_account_id    = var.workload_account_id
  recovery_account_id = var.recovery_account_id
  providers = {
    aws = aws.bunker
  }
}

module "workload_account" {
  source              = "./modules/workload-account"
  lag_vault_arn       = module.data_bunker_account.lag_vault_arn
  workload_account_id = var.workload_account_id
  org_id              = var.org_id
  data_bunker_account_id = var.data_bunker_account_id
  providers = {
    aws = aws.workload
  }
}
