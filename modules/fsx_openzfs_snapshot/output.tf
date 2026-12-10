output "fsx_openzfs_snapshot_arn" {
  description = "ARN of the snapshot"
  value       = element(concat(aws_fsx_openzfs_snapshot.fsx_openzfs_snapshot.*.arn, [""]), 0)
}
output "fsx_openzfs_snapshot_creation_time" {
  description = "Time that the snapshot was created"
  value       = element(concat(aws_fsx_openzfs_snapshot.fsx_openzfs_snapshot.*.creation_time, [""]), 0)
}
output "fsx_openzfs_snapshot_id" {
  description = "Identifier of the snapshot, e.g., fsvolsnap-12345678"
  value       = element(concat(aws_fsx_openzfs_snapshot.fsx_openzfs_snapshot.*.id, [""]), 0)
}
