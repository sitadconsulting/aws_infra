output "memorydb_cluster_arn" {
  description = "ARN of the cluster"
  value       = element(concat(aws_memorydb_cluster.memorydb_cluster.*.arn, [""]), 0)
}
output "memorydb_cluster_cluster_endpoint_address" {
  description = "DNS hostname of the cluster configuration endpoint"
  value       = element(concat(aws_memorydb_cluster.memorydb_cluster.cluster_endpoint.*.address, [""]), 0)
}
output "memorydb_cluster_cluster_endpoint_port" {
  description = "Port number that the cluster configuration endpoint is listening on"
  value       = element(concat(aws_memorydb_cluster.memorydb_cluster.cluster_endpoint.*.port, [""]), 0)
}
output "memorydb_cluster_engine_patch_version" {
  description = "Patch version number of the engine used by the cluster"
  value       = element(concat(aws_memorydb_cluster.memorydb_cluster.*.engine_patch_version, [""]), 0)
}
output "memorydb_cluster_id" {
  description = "Same as name"
  value       = element(concat(aws_memorydb_cluster.memorydb_cluster.*.id, [""]), 0)
}
output "memorydb_cluster_shards" {
  description = "Set of shards in this cluster"
  value       = element(concat(aws_memorydb_cluster.memorydb_cluster.*.shards, [""]), 0)
}
