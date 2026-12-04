output "organizations_delegated_administrator_arn" {
  description = "ARN of the delegated administrator's account"
  value       = element(concat(aws_organizations_delegated_administrator.organizations_delegated_administrator.*.arn, [""]), 0)
}
output "organizations_delegated_administrator_delegation_enabled_date" {
  description = "Date when the account was made a delegated administrator"
  value       = element(concat(aws_organizations_delegated_administrator.organizations_delegated_administrator.*.delegation_enabled_date, [""]), 0)
}
output "organizations_delegated_administrator_email" {
  description = "Email address that is associated with the delegated administrator's AWS account"
  value       = element(concat(aws_organizations_delegated_administrator.organizations_delegated_administrator.*.email, [""]), 0)
}
output "organizations_delegated_administrator_id" {
  description = "Unique identifier (ID) of the delegated administrator"
  value       = element(concat(aws_organizations_delegated_administrator.organizations_delegated_administrator.*.id, [""]), 0)
}
output "organizations_delegated_administrator_joined_method" {
  description = "Method by which the delegated administrator's account joined the organization"
  value       = element(concat(aws_organizations_delegated_administrator.organizations_delegated_administrator.*.joined_method, [""]), 0)
}
output "organizations_delegated_administrator_joined_timestamp" {
  description = "Date when the delegated administrator's account became a part of the organization"
  value       = element(concat(aws_organizations_delegated_administrator.organizations_delegated_administrator.*.joined_timestamp, [""]), 0)
}
output "organizations_delegated_administrator_name" {
  description = "Friendly name of the delegated administrator's account"
  value       = element(concat(aws_organizations_delegated_administrator.organizations_delegated_administrator.*.name, [""]), 0)
}
output "organizations_delegated_administrator_status" {
  description = "Status of the delegated administrator's account in the organization"
  value       = element(concat(aws_organizations_delegated_administrator.organizations_delegated_administrator.*.status, [""]), 0)
}
