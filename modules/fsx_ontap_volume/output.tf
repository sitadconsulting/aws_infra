output "fsx_ontap_volume_aggregate_configuration.total_constituents" {
  description = "Total amount of constituents for a FLEXGROUP volume. This would equal constituents_per_aggregate x aggregates"
  value       = element(concat(aws_fsx_ontap_volume.fsx_ontap_volume.*.aggregate_configuration.total_constituents, [""]), 0)
}
output "fsx_ontap_volume_arn" {
  description = "ARN of the volume"
  value       = element(concat(aws_fsx_ontap_volume.fsx_ontap_volume.*.arn, [""]), 0)
}
output "fsx_ontap_volume_file_system_id" {
  description = "File system for the volume, e.g. fs-12345679"
  value       = element(concat(aws_fsx_ontap_volume.fsx_ontap_volume.*.file_system_id, [""]), 0)
}
output "fsx_ontap_volume_flexcache_endpoint_type" {
  description = "File system for the volume, e.g. fs-12345679"
  value       = element(concat(aws_fsx_ontap_volume.fsx_ontap_volume.*.flexcache_endpoint_type, [""]), 0)
}
output "fsx_ontap_volume_id" {
  description = "Identifier of the volume, e.g., fsvol-12345678"
  value       = element(concat(aws_fsx_ontap_volume.fsx_ontap_volume.*.id, [""]), 0)
}
output "fsx_ontap_volume_uuid" {
  description = "Volume's UUID (universally unique identifier)"
  value       = element(concat(aws_fsx_ontap_volume.fsx_ontap_volume.*.uuid, [""]), 0)
}
