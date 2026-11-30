output "memorydb_multi_region_cluster_arn" {
  description = "ARN of the multi-region cluster"
  value       = element(concat(aws_memorydb_multi_region_cluster.memorydb_multi_region_cluster.*.arn, [""]), 0)
}
output "memorydb_multi_region_cluster_multi_region_cluster_name" {
  description = "Name of the multi-region cluster"
  value       = element(concat(aws_memorydb_multi_region_cluster.memorydb_multi_region_cluster.*.multi_region_cluster_name, [""]), 0)
}
output "memorydb_multi_region_cluster_status" {
  description = "Status of the multi-region cluster"
  value       = element(concat(aws_memorydb_multi_region_cluster.memorydb_multi_region_cluster.*.status, [""]), 0)
}
