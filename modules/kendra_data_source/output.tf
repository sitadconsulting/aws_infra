output "kendra_data_source_arn" {
  description = "ARN of the Data Source"
  value       = element(concat(aws_kendra_data_source.kendra_data_source.*.arn, [""]), 0)
}
output "kendra_data_source_created_at" {
  description = "Unix time stamp of when the Data Source was created"
  value       = element(concat(aws_kendra_data_source.kendra_data_source.*.created_at, [""]), 0)
}
output "kendra_data_source_data_source_id" {
  description = "Unique identifiers of the Data Source"
  value       = element(concat(aws_kendra_data_source.kendra_data_source.*.data_source_id, [""]), 0)
}
output "kendra_data_source_error_message" {
  description = "When the Status field value is FAILED, contains a description of the error that caused the Data Source to fail"
  value       = element(concat(aws_kendra_data_source.kendra_data_source.*.error_message, [""]), 0)
}
output "kendra_data_source_id" {
  description = "Unique identifiers of the Data Source and index separated by a slash (/)"
  value       = element(concat(aws_kendra_data_source.kendra_data_source.*.id, [""]), 0)
}
output "kendra_data_source_status" {
  description = "Current status of the Data Source. When the status is ACTIVE the Data Source is ready to use. When the status is FAILED, the error_message field contains the reason that the Data Source failed"
  value       = element(concat(aws_kendra_data_source.kendra_data_source.*.status, [""]), 0)
}
output "kendra_data_source_updated_at" {
  description = "Unix time stamp of when the Data Source was last updated"
  value       = element(concat(aws_kendra_data_source.kendra_data_source.*.updated_at, [""]), 0)
}
