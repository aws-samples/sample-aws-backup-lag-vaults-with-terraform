# AWS Backup logically air-gapped vault with Terraform

This solution demonstrates how you can use Terraform to deploy AWS Backup logically air-gapped vaults and set up backup copies across accounts within your organization. The modules provided must be modified to fit the specific requirements of your organization.

## Prerequisites
- [AWS Organizations](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_getting-started.html) with access to the Management account.
- [AWS Backup features](https://docs.aws.amazon.com/organizations/latest/userguide/services-that-can-integrate-backup.html) enabled for your organization.
- An AWS account to use as your _workload account_, a _data bunker account_, and optionally a _recovery account_.
- [Terraform 1.11.0](https://developer.hashicorp.com/terraform/install) or later installed.

## Solution overview

This solution deploys an AWS Backup vault in a _workload account_ which acts as the primary vault, this account should contain AWS services with data to protect. A backup plan is also created to target supported AWS resources [by tag](https://docs.aws.amazon.com/aws-backup/latest/devguide/assigning-resources.html) and create a backup within the primary vault. The vault is protected by a resource policy, only allowing the IAM roles created as part of the solution to perform backups and restores. The vault is also encrypted by a customer-managed AWS KMS key.

Part of the backup plan includes copying the recovery point into an AWS Backup logically air-gapped vaut, which is located within the _data bunker account_. This is also deployed by the solution and shared across accounts using AWS Resource Access Manager (RAM). The vault has a policy allowing only the _workload account_ to copy recovery points. The vault has a minimum and maximum retention period of 7 days. By default, a logically air-gapped vault's recovery points are protected by compliance mode, meaning they [cannot be deleted until after the retention period](https://docs.aws.amazon.com/aws-backup/latest/devguide/vault-lock.html). Lastly, this vault is also shared with the _recovery account_ to restore recovery points.

![Diagram showing three accounts with backup resources deployed.](./solution-overview.png)

## Getting started

### Initialize Terraform

1. To manage the Terraform state, Amazon S3 is used to store our `.tfstate` file and maintain the lock state of our environment. Create or use an existing S3 bucket and update the `backend.tf` file with the appropriate values. You can learn more about protecting sensitive data in the Terraform state file using the [AWS Prescriptive Guidance](https://docs.aws.amazon.com/prescriptive-guidance/latest/secure-sensitive-data-secrets-manager-terraform/terraform-state-file.html).

2. If you plan to use the _OrganizationAccountAccessRole_ IAM role for cross-account operations, you do not need to create any additional roles for managing these resources. However, you will need to update the trust relationships with the `Principal` for the IAM role or user you will be using to run the Terraform commands from in the _management account_.

As a best practice, you should create roles specifically for Terraform to assume in each account, following the principle of least privilege. Update the `role_arn` within the `provider.tf` file with the roles you will use.

3. Run the `terraform init` command to initialize the working directory and install the plugin for the AWS provider.

### Deploy resources

1. Set up the Terraform variables required to deploy resources into the accounts. Create a `terraform.tfvars` file in the root module and populate it with the appropriate values.

The `workload_account_id` is the account number of the _workload account_, which contains resources that you wish to back up. The `data_bunker_account_id` is the account number of the _data bunker account_. The `recovery_account_id` is the account you wish to use to recovery your resources from the AWS Backup logically air-gapped vault. The `org_id` is the [AWS Organizations ID](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_view_org.html#orgs_view_org), which you can find in the AWS Organizations console in your _management account_.

Here is an example of the `terraform.tfvars` file.

```
data_bunker_account_id = "012345678901"
workload_account_id = "012345678901"
recovyer_account_id = "012345678901"
org_id = "o-a12b3cdefg"
aws_region = "eu-central-1"
```

2. Run the `terrafrom apply` command, review the plan, and deploy the resources within your workload and data bunker accounts.

## Considerations

As mentioned in the [getting started](#getting-started) section, this sample uses the _OrganizationAccountAccessRole_ IAM role, which is [created for accounts](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_manage_accounts_access.html) within an orgnaization. If you would like to follow along with this sample, you will need to update the trust relationships of the role with the `Principle` of the IAM role or user you will be using to run the Terraform commands from in the _management account_. However, it is recommended to create a new role that is present in your accounts that Terraform can assume, instead. If you have done so, update the `role_arn` within he `provider.tf` file with the new IAM role ARN.

The sample uses customer-managed keys (CMK) in AWS KMS in the _workload account_. It is important that you configure these to your requirements. Key deletion windows and rotation can be set within the `variables.tf` file. It is also important [to monitor](https://docs.aws.amazon.com/kms/latest/developerguide/monitoring-overview.html) AWS KMS to control and understand the availability, state, and usage of the customer-managed keys.

An AWS Backup logically air-gapped vault uses vault lock in complaince mode. This means the recovery points are immutable and cannot be removed or altered by any user or by AWS. Once the lock expires, the recovery point can then be deleted. More details on vault lock and compliance mode can be found in the [AWS Developer Guide](https://docs.aws.amazon.com/aws-backup/latest/devguide/vault-lock.html#backup-vault-lock-modes).

Finally, within a multi-account environment Amazon EventBridge can be used to [monitor important changes](https://docs.aws.amazon.com/organizations/latest/userguide/orgs_tutorials_cwe.html) to your organization, such as creation or deletion of resource, or exceptional usage of resources.

## Security

See [CONTRIBUTING](CONTRIBUTING.md#security-issue-notifications) for more information.

## License

This library is licensed under the MIT-0 License. See the LICENSE file.
