output "organizations_organization_accounts" {
  description = "List of organization accounts including the master account. For a list excluding the master account, see the non_master_accounts attribute. All elements have these attributes"
  value       = element(concat(aws_organizations_organization.organizations_organization.*.accounts, [""]), 0)
}
output "organizations_organization_arn" {
  description = "ARN of the organization"
  value       = element(concat(aws_organizations_organization.organizations_organization.*.arn, [""]), 0)
}
output "organizations_organization_id" {
  description = "Identifier of the organization"
  value       = element(concat(aws_organizations_organization.organizations_organization.*.id, [""]), 0)
}
output "organizations_organization_master_account_arn" {
  description = "ARN of the master account"
  value       = element(concat(aws_organizations_organization.organizations_organization.*.master_account_arn, [""]), 0)
}
output "organizations_organization_master_account_email" {
  description = "Email address of the master account"
  value       = element(concat(aws_organizations_organization.organizations_organization.*.master_account_email, [""]), 0)
}
output "organizations_organization_master_account_id" {
  description = "Identifier of the master account"
  value       = element(concat(aws_organizations_organization.organizations_organization.*.master_account_id, [""]), 0)
}
output "organizations_organization_master_account_name" {
  description = "Name of the master account"
  value       = element(concat(aws_organizations_organization.organizations_organization.*.master_account_name, [""]), 0)
}
output "organizations_organization_non_master_accounts" {
  description = "List of organization accounts excluding the master account. For a list including the master account, see the accounts attribute. All elements have these attributes"
  value       = element(concat(aws_organizations_organization.organizations_organization.*.non_master_accounts, [""]), 0)
}
output "organizations_organization_roots" {
  description = "List of organization roots. All elements have these attributes"
  value       = element(concat(aws_organizations_organization.organizations_organization.*.roots, [""]), 0)
}
