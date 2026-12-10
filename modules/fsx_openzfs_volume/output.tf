output "fsx_openzfs_volume_arn" {
  description = "ARN of the file system"
  value       = element(concat(aws_fsx_openzfs_volume.fsx_openzfs_volume.*.arn, [""]), 0)
}
output "fsx_openzfs_volume_id" {
  description = "Identifier of the file system, e.g., fsvol-12345678"
  value       = element(concat(aws_fsx_openzfs_volume.fsx_openzfs_volume.*.id, [""]), 0)
}
