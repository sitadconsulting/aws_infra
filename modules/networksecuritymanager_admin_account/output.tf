output "networksecuritymanager_admin_account_status" {
  description = "Status of the administrator account. Valid values: ONBOARDED, OFFBOARDED"
  value       = element(concat(aws_networksecuritymanager_admin_account.networksecuritymanager_admin_account.*.status, [""]), 0)
}
