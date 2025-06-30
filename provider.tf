terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = ">=4.27.0"
    }
  }
  required_version = ">= 1.3.6"
}

# provider defintion for the central backup account
provider "aws" {
  alias  = "bunker"
  region = var.aws_region
  assume_role {
    role_arn = "arn:aws:iam::${var.data_bunker_account_id}:role/OrganizationAccountAccessRole"
  }
}

# provider defintion for the central backup account
provider "aws" {
  alias  = "workload"
  region = var.aws_region
  assume_role {
    role_arn = "arn:aws:iam::${var.workload_account_id}:role/OrganizationAccountAccessRole"
  }
}
