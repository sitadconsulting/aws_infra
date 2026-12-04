output "organizations_organizational_unit_accounts" {
  description = "List of child accounts for this Organizational Unit. Does not return account information for child Organizational Units. All elements have these attributes"
  value       = element(concat(aws_organizations_organizational_unit.organizations_organizational_unit.*.accounts, [""]), 0)
}
output "organizations_organizational_unit_arn" {
  description = "ARN of the organizational unit"
  value       = element(concat(aws_organizations_organizational_unit.organizations_organizational_unit.*.arn, [""]), 0)
}
output "organizations_organizational_unit_id" {
  description = "Identifier of the organization unit"
  value       = element(concat(aws_organizations_organizational_unit.organizations_organizational_unit.*.id, [""]), 0)
}
