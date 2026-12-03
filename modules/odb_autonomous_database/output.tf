output "odb_autonomous_database_actual_used_data_storage_size_in_tbs" {
  description = "Actual data storage currently in use, in TB"
  value       = element(concat(aws_odb_autonomous_database.odb_autonomous_database.*.actual_used_data_storage_size_in_tbs, [""]), 0)
}
output "odb_autonomous_database_allocated_storage_size_in_tbs" {
  description = "Storage currently allocated, in TB"
  value       = element(concat(aws_odb_autonomous_database.odb_autonomous_database.*.allocated_storage_size_in_tbs, [""]), 0)
}
output "odb_autonomous_database_arn" {
  description = "ARN of the Autonomous Database"
  value       = element(concat(aws_odb_autonomous_database.odb_autonomous_database.*.arn, [""]), 0)
}
output "odb_autonomous_database_availability_zone" {
  description = "Availability Zone of the database"
  value       = element(concat(aws_odb_autonomous_database.odb_autonomous_database.*.availability_zone, [""]), 0)
}
output "odb_autonomous_database_availability_zone_id" {
  description = "Availability Zone ID of the database"
  value       = element(concat(aws_odb_autonomous_database.odb_autonomous_database.*.availability_zone_id, [""]), 0)
}
output "odb_autonomous_database_available_upgrade_versions" {
  description = "Oracle Database versions available for upgrade"
  value       = element(concat(aws_odb_autonomous_database.odb_autonomous_database.*.available_upgrade_versions, [""]), 0)
}
output "odb_autonomous_database_compute_model" {
  description = "Compute model, either ECPU or OCPU"
  value       = element(concat(aws_odb_autonomous_database.odb_autonomous_database.*.compute_model, [""]), 0)
}
output "odb_autonomous_database_created_at" {
  description = "Creation date and time"
  value       = element(concat(aws_odb_autonomous_database.odb_autonomous_database.*.created_at, [""]), 0)
}
output "odb_autonomous_database_database_type" {
  description = "Autonomous Database type"
  value       = element(concat(aws_odb_autonomous_database.odb_autonomous_database.*.database_type, [""]), 0)
}
output "odb_autonomous_database_id" {
  description = "Unique Autonomous Database identifier. This is the Terraform resource ID"
  value       = element(concat(aws_odb_autonomous_database.odb_autonomous_database.*.id, [""]), 0)
}
output "odb_autonomous_database_oci_resource_anchor_name" {
  description = "OCI resource anchor name"
  value       = element(concat(aws_odb_autonomous_database.odb_autonomous_database.*.oci_resource_anchor_name, [""]), 0)
}
output "odb_autonomous_database_oci_url" {
  description = "OCI console URL"
  value       = element(concat(aws_odb_autonomous_database.odb_autonomous_database.*.oci_url, [""]), 0)
}
output "odb_autonomous_database_ocid" {
  description = "Oracle Cloud Identifier"
  value       = element(concat(aws_odb_autonomous_database.odb_autonomous_database.*.ocid, [""]), 0)
}
output "odb_autonomous_database_odb_network_arn" {
  description = "ARN of the associated ODB network"
  value       = element(concat(aws_odb_autonomous_database.odb_autonomous_database.*.odb_network_arn, [""]), 0)
}
output "odb_autonomous_database_percent_progress" {
  description = "Progress of the current operation"
  value       = element(concat(aws_odb_autonomous_database.odb_autonomous_database.*.percent_progress, [""]), 0)
}
output "odb_autonomous_database_private_endpoint" {
  description = "Private endpoint hostname"
  value       = element(concat(aws_odb_autonomous_database.odb_autonomous_database.*.private_endpoint, [""]), 0)
}
output "odb_autonomous_database_service_console_url" {
  description = "Oracle service console URL"
  value       = element(concat(aws_odb_autonomous_database.odb_autonomous_database.*.service_console_url, [""]), 0)
}
output "odb_autonomous_database_source_id" {
  description = "ID of the source database or backup"
  value       = element(concat(aws_odb_autonomous_database.odb_autonomous_database.*.source_id, [""]), 0)
}
output "odb_autonomous_database_sql_web_developer_url" {
  description = "Oracle SQL Developer Web URL"
  value       = element(concat(aws_odb_autonomous_database.odb_autonomous_database.*.sql_web_developer_url, [""]), 0)
}
output "odb_autonomous_database_status" {
  description = "Current database lifecycle status"
  value       = element(concat(aws_odb_autonomous_database.odb_autonomous_database.*.status, [""]), 0)
}
output "odb_autonomous_database_status_reason" {
  description = "Additional lifecycle status information"
  value       = element(concat(aws_odb_autonomous_database.odb_autonomous_database.*.status_reason, [""]), 0)
}
