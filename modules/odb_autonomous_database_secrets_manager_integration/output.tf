output "odb_autonomous_database_secrets_manager_integration_id" {
  description = "Region where the integration is managed"
  value       = element(concat(aws_odb_autonomous_database_secrets_manager_integration.odb_autonomous_database_secrets_manager_integration.*.id, [""]), 0)
}
output "odb_autonomous_database_secrets_manager_integration_role_arn" {
  description = "ARN of the Oracle-managed service role that assumes the customer-managed IAM role"
  value       = element(concat(aws_odb_autonomous_database_secrets_manager_integration.odb_autonomous_database_secrets_manager_integration.*.role_arn, [""]), 0)
}
output "odb_autonomous_database_secrets_manager_integration_status" {
  description = "Current lifecycle status of the service role"
  value       = element(concat(aws_odb_autonomous_database_secrets_manager_integration.odb_autonomous_database_secrets_manager_integration.*.status, [""]), 0)
}
output "odb_autonomous_database_secrets_manager_integration_status_reason" {
  description = "Additional lifecycle-status information, if available"
  value       = element(concat(aws_odb_autonomous_database_secrets_manager_integration.odb_autonomous_database_secrets_manager_integration.*.status_reason, [""]), 0)
}
