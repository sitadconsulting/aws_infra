output "organizations_account_arn" {
  description = "ARN for this account"
  value       = element(concat(aws_organizations_account.organizations_account.*.arn, [""]), 0)
}
output "organizations_account_govcloud_id" {
  description = "ID for a GovCloud account created with the account"
  value       = element(concat(aws_organizations_account.organizations_account.*.govcloud_id, [""]), 0)
}
output "organizations_account_id" {
  description = "AWS account ID"
  value       = element(concat(aws_organizations_account.organizations_account.*.id, [""]), 0)
}
output "organizations_account_joined_method" {
  description = "Method by which the account joined the organization"
  value       = element(concat(aws_organizations_account.organizations_account.*.joined_method, [""]), 0)
}
output "organizations_account_joined_timestamp" {
  description = "Date the account became a part of the organization"
  value       = element(concat(aws_organizations_account.organizations_account.*.joined_timestamp, [""]), 0)
}
output "organizations_account_state" {
  description = "State of the account in the organization"
  value       = element(concat(aws_organizations_account.organizations_account.*.state, [""]), 0)
}
