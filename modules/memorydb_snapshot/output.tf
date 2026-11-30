output "memorydb_snapshot_arn" {
  description = "ARN of the snapshot"
  value       = element(concat(aws_memorydb_snapshot.memorydb_snapshot.*.arn, [""]), 0)
}
output "memorydb_snapshot_cluster_configuration" {
  description = "Configuration of the cluster from which the snapshot was taken"
  value       = element(concat(aws_memorydb_snapshot.memorydb_snapshot.*.cluster_configuration, [""]), 0)
}
output "memorydb_snapshot_id" {
  description = "Name of the snapshot"
  value       = element(concat(aws_memorydb_snapshot.memorydb_snapshot.*.id, [""]), 0)
}
output "memorydb_snapshot_source" {
  description = "Whether the snapshot is from an automatic backup (automated) or was created manually (manual)"
  value       = element(concat(aws_memorydb_snapshot.memorydb_snapshot.*.source, [""]), 0)
}
